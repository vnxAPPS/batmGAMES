import 'dart:async';
import 'dart:math';

/// Этап игры в комнате.
enum RoomPhase { lobby, question, reveal, over }

/// Игрок с телефона.
class PartyPlayer {
  PartyPlayer(this.id, this.name, this.token);

  final int id;
  final String name;

  /// Секрет телефона: с ним игрок возвращается после обрыва связи.
  final String token;
  int score = 0;
  bool connected = true;

  /// Адрес телефона в домашней сети: второе окно того же телефона с тем же
  /// именем — это тот же игрок, а не новый «Дима 2».
  String? address;
}

/// Почему телефон не пустили в комнату.
enum JoinRefusal {
  /// Все места заняты.
  full,

  /// Игра идёт, а такого выбывшего игрока нет.
  started,

  /// Секрет от другой игры (старая вкладка с прошлого раза): сам телефон
  /// в новую игру не входит — игрок нажимает «Играть».
  stale,
}

/// Вопрос на одном языке: текст и варианты в том же порядке, что и у
/// [PartyQuestion.options].
class PartyText {
  const PartyText({this.text, this.options = const []});

  final String? text;
  final List<String> options;
}

/// Вопрос раунда, каким его видит комната: варианты, верный ответ и
/// короткий текст вопроса. Целиком вопрос показывает телевизор; текст на
/// телефоне — свёрнутая строка, чтобы перечитать, не поднимая глаз.
///
/// Числовой вопрос ([numeric]) — без вариантов: телефон вводит число, а
/// [answer] — само верное число (как «?» в vnxMATH).
class PartyQuestion {
  const PartyQuestion({
    required this.options,
    required this.answer,
    this.text,
    this.numeric = false,
    this.translations = const {},
  });

  /// Числовой вопрос: ответ — число, введённое на телефоне.
  const PartyQuestion.number(
    this.answer, {
    this.text,
    this.translations = const {},
  }) : options = const [],
       numeric = true;

  final List<String> options;
  final int answer;
  final bool numeric;

  /// Текст вопроса для телефонов (условие и сам вопрос).
  final String? text;

  /// Тот же вопрос на каждом языке игры (`ru`, `en`, `tr`): телефон
  /// показывает его на своём языке целиком — и текст, и варианты. [text] и
  /// [options] — язык экрана, на случай если у телефона языка нет.
  final Map<String, PartyText> translations;

  /// Самое большое по модулю число, которое принимаем в ответ.
  static const maxNumber = 9999999;

  /// Самый длинный текст вопроса, который уходит на телефоны.
  static const maxText = 1200;
}

/// Ответ игрока: какой вариант и через сколько миллисекунд после показа.
class PartyAnswer {
  const PartyAnswer(this.option, this.ms);

  final int option;
  final int ms;
}

/// Итог раунда: верные ответы по скорости и начисленные очки.
class RoundResult {
  const RoundResult({
    required this.number,
    required this.right,
    required this.correct,
    required this.points,
  });

  final int number;
  final int right;

  /// Верно ответившие, от самого быстрого.
  final List<(PartyPlayer, int)> correct;

  /// Очки за раунд по id игрока (0 — неверно или без ответа).
  final Map<int, int> points;

  PartyPlayer? get first => correct.isEmpty ? null : correct.first.$1;
}

/// Очки за верный ответ по месту: первому 3, второму 2, остальным 1.
int pointsForPlace(int place) => switch (place) {
  0 => 3,
  1 => 2,
  _ => 1,
};

/// Комната vnxAIRconnect без сети: игроки, раунды, ответы, очки. Время
/// меряет сама комната (часы телевизора), поэтому быстрый телефон не
/// может «соврать» о своём времени.
class PartyRoom {
  PartyRoom({
    this.maxPlayers = 8,
    Random? random,
    Stopwatch? clock,
    String Function(int n)? defaultName,
    DateTime Function()? now,
  }) : _random = random ?? Random.secure(),
       _clock = clock ?? Stopwatch(),
       _now = now ?? DateTime.now,
       defaultName = defaultName ?? ((n) => 'Player $n');

  final int maxPlayers;

  /// Имя для того, кто не ввёл своё: «Игрок 2» на языке экрана игры
  /// (имена видят все на общем экране). Игра задаёт его под свой язык.
  String Function(int n) defaultName;
  final Random _random;
  final Stopwatch _clock;
  final DateTime Function() _now;
  final _changes = StreamController<void>.broadcast();
  final _nextRequests = StreamController<PartyPlayer>.broadcast();

  final List<PartyPlayer> players = [];
  RoomPhase phase = RoomPhase.lobby;

  /// Номер текущего раунда, с 1; 0 — игра не начата.
  int round = 0;
  PartyQuestion? question;
  final Map<int, PartyAnswer> answers = {};
  RoundResult? last;
  int _nextId = 1;

  /// Когда игра сама перейдёт дальше после итога раунда; `null` — сама
  /// не перейдёт.
  DateTime? autoNextAt;

  /// Подсказка к текущему вопросу: игра открывает её на середине времени
  /// (сложные загадки vnxMATH). Видна и на экране, и на телефонах.
  String? hint;

  /// Подсказка на каждом языке игры, как [PartyQuestion.translations].
  Map<String, String> hints = const {};

  /// Открыть подсказку к текущему вопросу.
  void showHint(String text, {Map<String, String> translations = const {}}) {
    if (phase != RoomPhase.question || hint == text) return;
    hint = text;
    hints = translations;
    _changed();
  }

  /// Любое изменение: игрок пришёл или ушёл, ответ, раунд.
  Stream<void> get changes => _changes.stream;

  /// Ведущий нажал на телефоне «Начать игру», «Дальше» или «Сыграть ещё».
  /// Что это значит сейчас, решает игра.
  Stream<PartyPlayer> get nextRequests => _nextRequests.stream;

  /// Ведущий — первый по порядку подключения из тех, кто на связи. С его
  /// телефона игру можно вести без пульта телевизора.
  PartyPlayer? get host {
    for (final p in players) {
      if (p.connected) return p;
    }
    return null;
  }

  /// Сколько секунд осталось до перехода дальше (с округлением вверх).
  int? get nextIn {
    final at = autoNextAt;
    if (at == null) return null;
    final ms = at.difference(_now()).inMilliseconds;
    return ms <= 0 ? 0 : (ms + 999) ~/ 1000;
  }

  void _changed() {
    if (!_changes.isClosed) _changes.add(null);
  }

  List<PartyPlayer> get standings =>
      [...players]..sort((a, b) => b.score.compareTo(a.score));

  bool get allAnswered =>
      phase == RoomPhase.question &&
      players.where((p) => p.connected).every((p) => answers.containsKey(p.id));

  /// Почему последний [join] вернул `null`.
  JoinRefusal? refusal;

  /// Секреты игроков, которые ушли из лобби этой игры: вернувшись (Wi-Fi
  /// моргнул), они входят сами, без кнопки.
  final Map<String, String> _recent = {};

  /// Новый игрок (только до начала игры) или возвращение: по секрету с
  /// того же телефона или, если секрет потерян (другой браузер, страницу
  /// закрыли в приватном режиме), по тому же имени — к выбывшему игроку со
  /// всеми очками. С того же адреса и с тем же именем — тот же игрок, даже
  /// если старое окно ещё на связи. `null` — не пустили, причина в
  /// [refusal].
  ///
  /// Секрет, которого эта комната не выдавала (вкладка с прошлой игры),
  /// сам по себе в игру не пускает: иначе забытая вкладка в кармане
  /// становится лишним игроком, который никогда не отвечает.
  PartyPlayer? join(String rawName, {String? token, String? address}) {
    refusal = null;
    if (token != null) {
      for (final p in players) {
        if (p.token == token) return _back(p, address);
      }
      final name = _recent.remove(token);
      if (name == null) return _refuse(JoinRefusal.stale);
      if (phase == RoomPhase.lobby && players.length < maxPlayers) {
        final p = PartyPlayer(_nextId++, _uniqueName(name), token)
          ..address = address;
        players.add(p);
        _changed();
        return p;
      }
      rawName = rawName.trim().isEmpty ? name : rawName;
    }
    final same = _sameDevice(rawName, address);
    if (same != null) return _back(same, address);
    if (phase != RoomPhase.lobby) {
      final back = _returning(rawName);
      if (back == null) return _refuse(JoinRefusal.started);
      return _back(back, address);
    }
    if (players.length >= maxPlayers) return _refuse(JoinRefusal.full);
    final p = PartyPlayer(_nextId++, _uniqueName(rawName), _newToken())
      ..address = address;
    players.add(p);
    _changed();
    return p;
  }

  PartyPlayer _back(PartyPlayer p, String? address) {
    p.connected = true;
    if (address != null) p.address = address;
    _changed();
    return p;
  }

  PartyPlayer? _refuse(JoinRefusal why) {
    refusal = why;
    return null;
  }

  /// Тот же телефон (адрес) и то же имя: второе окно браузера, приложение
  /// камеры вместо браузера. Без адреса не угадываем.
  PartyPlayer? _sameDevice(String raw, String? address) {
    if (address == null) return null;
    final name = _norm(raw);
    if (name.isEmpty) return null;
    return players
        .where((p) => p.address == address && p.name.toLowerCase() == name)
        .firstOrNull;
  }

  /// Телефон отключился. В лобби игрок уходит совсем, в игре — ждёт
  /// возвращения со своими очками.
  void leave(PartyPlayer p) {
    if (phase == RoomPhase.lobby) {
      players.remove(p);
      _recent[p.token] = p.name;
    } else {
      p.connected = false;
    }
    _changed();
  }

  /// Запрос «дальше» с телефона: только от ведущего и только там, где
  /// «дальше» есть — в лобби, на итоге раунда и на итогах игры.
  bool requestNext(PartyPlayer p) {
    if (p != host || phase == RoomPhase.question) return false;
    if (!_nextRequests.isClosed) _nextRequests.add(p);
    return true;
  }

  /// Перейти дальше само через [delay] (телефоны показывают отсчёт).
  void countdown(Duration delay) {
    autoNextAt = _now().add(delay);
    _changed();
  }

  /// Показать вопрос: часы пошли.
  void ask(PartyQuestion q) {
    autoNextAt = null;
    hint = null;
    hints = const {};
    question = q;
    round += 1;
    answers.clear();
    phase = RoomPhase.question;
    _clock
      ..reset()
      ..start();
    _changed();
  }

  /// Ответ с телефона. Засчитывается первый ответ на текущий вопрос.
  bool answer(PartyPlayer p, {required int round, required int option}) {
    final q = question;
    if (phase != RoomPhase.question || q == null) return false;
    if (round != this.round || answers.containsKey(p.id)) return false;
    if (q.numeric
        ? option.abs() > PartyQuestion.maxNumber
        : option < 0 || option >= q.options.length) {
      return false;
    }
    answers[p.id] = PartyAnswer(option, _clock.elapsedMilliseconds);
    _changed();
    return true;
  }

  /// Открыть ответ: кто первым ответил верно, начислить очки.
  RoundResult reveal() {
    final q = question!;
    final correct = [
      for (final p in players)
        if (answers[p.id]?.option == q.answer) (p, answers[p.id]!.ms),
    ]..sort((a, b) => a.$2.compareTo(b.$2));
    final points = {for (final p in players) p.id: 0};
    for (final (place, (p, _)) in correct.indexed) {
      final add = pointsForPlace(place);
      p.score += add;
      points[p.id] = add;
    }
    _clock.stop();
    phase = RoomPhase.reveal;
    last = RoundResult(
      number: round,
      right: q.answer,
      correct: correct,
      points: points,
    );
    _changed();
    return last!;
  }

  void finish() {
    autoNextAt = null;
    phase = RoomPhase.over;
    _changed();
  }

  /// Новая игра с теми же игроками: очки обнуляются.
  void restart() {
    for (final p in players) {
      p.score = 0;
    }
    for (final p in players.where((p) => !p.connected)) {
      _recent[p.token] = p.name;
    }
    players.removeWhere((p) => !p.connected);
    round = 0;
    question = null;
    hint = null;
    hints = const {};
    last = null;
    autoNextAt = null;
    answers.clear();
    phase = RoomPhase.lobby;
    _changed();
  }

  /// Место игрока в таблице (с 1); при равных очках место общее.
  int placeOf(PartyPlayer p) =>
      1 + players.where((o) => o.score > p.score).length;

  void dispose() {
    _changes.close();
    _nextRequests.close();
  }

  /// Выбывший игрок с этим именем (без учёта регистра). Без имени — если
  /// выбыл ровно один игрок, это он.
  PartyPlayer? _returning(String raw) {
    final name = _norm(raw);
    final away = players.where((p) => !p.connected).toList();
    if (name.isEmpty) return away.length == 1 ? away.single : null;
    return away.where((p) => p.name.toLowerCase() == name).firstOrNull;
  }

  static String _norm(String raw) =>
      raw.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();

  String _uniqueName(String raw) {
    var name = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
    final taken = players.map((p) => p.name).toSet();
    if (name.isEmpty) {
      // Номер — по порядку прихода: второй без имени после Ани — «Игрок 2».
      for (var n = players.length + 1; ; n++) {
        if (!taken.contains(defaultName(n))) return defaultName(n);
      }
    }
    if (name.length > 16) name = name.substring(0, 16).trimRight();
    if (!taken.contains(name)) return name;
    for (var i = 2; ; i++) {
      if (!taken.contains('$name $i')) return '$name $i';
    }
  }

  String _newToken() =>
      List.generate(16, (_) => _random.nextInt(16).toRadixString(16)).join();
}

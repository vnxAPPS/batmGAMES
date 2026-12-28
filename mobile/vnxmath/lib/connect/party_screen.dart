import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:vnx_connect/deck.dart';
import 'package:vnx_connect/vnx_connect.dart';

import '../l10n.dart';
import '../progress_scope.dart';
import '../puzzles/levels.dart';
import '../puzzles/model.dart';
import '../screens/page.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/confetti.dart';
import '../widgets/puzzle_views.dart';
import 'rejoin.dart';

/// Сколько загадок в игре и сколько секунд на ответ (число надо найти и
/// вписать — дольше, чем выбрать вариант). Чем дальше загадка, тем она
/// сложнее и тем больше времени. Раунд кончается, как только ответили все,
/// — на лёгких загадках запас не затягивает игру.
const partyRounds = 10;
const partySeconds = 45;

/// Секунды на загадку по номеру уровня: 1–20 — 45, 21–40 — 60, с 41-го —
/// 75. Граница — по номеру, а не по доле списка: с новыми уровнями трудные
/// загадки не должны получать меньше времени, чем раньше.
int partySecondsFor(Puzzle p) {
  final i = levels.indexOf(p);
  if (i < 0 || i < 20) return partySeconds;
  return i < 40 ? 60 : 75;
}

/// Подсказка — правило загадки — открывается, когда прошла половина
/// времени: сложное остаётся сложным, но никто не сидит без зацепки.
bool partyHintDue(int total, int left) => left <= total ~/ 2;

/// Загадка словами для телефонов: условие и, где можно, сама задача.
String partyText(Puzzle p, Lang lang) {
  final task = p.task.of(lang);
  final body = switch (p) {
    SequencePuzzle(:final items) => [
      for (final n in items) n?.toString() ?? '?',
    ].join(', '),
    GridPuzzle(:final cells) => [
      for (final row in cells)
        [for (final n in row) n?.toString() ?? '?'].join('  '),
    ].join('\n'),
    ShapesPuzzle(:final equations) => [
      for (final e in equations)
        '${e.left.map((t) => tokenText(t, lang)).join(' ')} = '
            '${e.right ?? '?'}',
    ].join('\n'),
    _ => null,
  };
  return body == null ? task : '$task\n$body';
}

/// Загадка для комнаты: число вместо «?», текст на языке экрана и на
/// каждом языке игры — телефон показывает его на своём языке.
PartyQuestion partyQuestion(Puzzle p, Lang lang) => PartyQuestion.number(
  p.answer,
  text: partyText(p, lang),
  translations: {
    for (final l in Lang.values) l.name: PartyText(text: partyText(p, l)),
  },
);

/// Подсказка загадки на каждом языке игры — для телефонов.
Map<String, String> partyHints(Puzzle p) => {
  for (final l in Lang.values) l.name: p.hint.of(l),
};

/// Загадка в истории vnxAIRconnect — по номеру уровня.
String partyId(Puzzle p) => 'L${levels.indexOf(p) + 1}';

/// Десять загадок из всех уровней: по одной из каждой «десятой» части,
/// так что сложность растёт от первой к последней. Внутри части — сначала
/// те, что ещё не выпадали ([seen]): шесть игр подряд без повторов.
List<Puzzle> partyPuzzles(List<String> seen, [math.Random? random]) {
  final r = random ?? math.Random();
  final step = levels.length ~/ partyRounds;
  return [
    for (var i = 0; i < partyRounds; i++)
      freshFirst(
        levels.sublist(i * step, (i + 1) * step),
        seen,
        partyId,
        r,
      ).first,
  ];
}

/// Цвета vnxMATH для общих частей экрана vnxAIRconnect.
const partyLook = PartyLook(
  font: font,
  accent: Palette.mint,
  accentLight: Palette.mintLight,
  text: Palette.text,
  textDim: Palette.textDim,
  gain: Palette.mint,
  glow: Palette.blue,
);

/// Через сколько итог раунда сам сменится следующим вопросом: хватает,
/// чтобы прочитать разбор. Ведущий может перейти раньше со своего телефона,
/// а можно и «ОК» на пульте.
const partyAutoNext = Duration(seconds: 15);

/// Связка экрана с сервером. В тестах подменяется: без сокетов.
class PartyController {
  PartyController({ConnectHost? host}) : host = host ?? ConnectHost();

  final ConnectHost host;
  PartyRoom get room => host.room;

  /// Экран проверил себя по адресу из QR-кода: телефоны попадут именно
  /// в эту игру.
  bool verified = true;

  /// Сколько раз телефоны обращались к экрану.
  int get requests => host.requests;
  Stream<void> get activity => host.activity;

  /// Адрес для телефонов или `null`, если устройство не в домашней сети.
  Future<String?> start() async {
    final ips = await ConnectHost.lanAddresses();
    if (ips.isEmpty) return null;
    for (final ip in ips) {
      final port = await host.startOn(ip);
      if (port != null) {
        verified = true;
        return 'http://$ip:$port/';
      }
    }
    // Самопроверка не прошла ни по одному адресу. Всё равно запускаем —
    // и честно предупреждаем на экране.
    verified = false;
    final port = await host.start();
    return 'http://${ips.first}:$port/';
  }

  Future<void> stop() => host.stop();
}

/// vnxAIRconnect в vnxMATH: загадка на экране, числа с телефонов, побеждает
/// тот, кто чаще первым отвечает верно. После каждого вопроса — разбор.
class PartyScreen extends StatefulWidget {
  const PartyScreen({super.key, this.controller, this.questions});

  final PartyController? controller;

  /// Вопросы игры (в тестах); иначе — случайные из банка.
  final List<Puzzle>? questions;

  @override
  State<PartyScreen> createState() => _PartyScreenState();
}

class _PartyScreenState extends State<PartyScreen> {
  late final PartyController _c = widget.controller ?? PartyController();
  StreamSubscription<void>? _sub;
  StreamSubscription<void>? _activity;
  StreamSubscription<PartyPlayer>? _phoneNext;
  Timer? _autoNext;
  Timer? _autoTick;
  String? _url;
  bool _starting = true;
  bool _hadPlayers = false;
  int _cheers = 0;
  late List<Puzzle> _questions = _pick();
  Timer? _timer;
  int _left = partySeconds;
  final _actionFocus = FocusNode();

  PartyRoom get _room => _c.room;
  Puzzle get _q => _questions[_room.round - 1];

  List<Puzzle> _pick() {
    if (widget.questions != null) return widget.questions!;
    final progress = ProgressScope.maybeOf(context);
    final picked = partyPuzzles(progress?.partySeen ?? const []);
    progress?.markPartySeen([for (final p in picked) partyId(p)]);
    return picked;
  }

  @override
  void initState() {
    super.initState();
    _sub = _room.changes.listen((_) => _onRoomChange());
    // Ведущий ведёт игру с телефона: пульт брать не нужно.
    _phoneNext = _room.nextRequests.listen((_) => _onPhoneNext());
    _activity = _c.activity.listen((_) {
      if (mounted) setState(() {});
    });
    _start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Без имени — «Игрок 2» на языке экрана: имена видят все.
    final l = L10n.of(context);
    _room.defaultName = l.playerN;
  }

  Future<void> _start() async {
    setState(() => _starting = true);
    String? url;
    try {
      url = await _c.start();
    } catch (_) {
      url = null;
    }
    if (!mounted) return;
    setState(() {
      _url = url;
      _starting = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _stopAutoNext();
    _sub?.cancel();
    _activity?.cancel();
    _phoneNext?.cancel();
    _actionFocus.dispose();
    _c.stop();
    super.dispose();
  }

  void _onRoomChange() {
    if (!mounted) return;
    setState(() {});
    final connected = _room.players.where((p) => p.connected).length;
    if (_room.phase == RoomPhase.question &&
        connected > 0 &&
        _room.allAnswered) {
      _reveal();
    }
    // Первый игрок в лобби — кнопка «Начать игру» оживает, и пульт
    // телевизора сразу на ней.
    final has = _room.players.isNotEmpty;
    if (has && !_hadPlayers && _room.phase == RoomPhase.lobby) _focusAction();
    _hadPlayers = has;
  }

  void _begin() {
    if (_room.players.isNotEmpty) _ask();
  }

  void _onPhoneNext() {
    if (!mounted) return;
    switch (_room.phase) {
      case RoomPhase.lobby:
        _begin();
      case RoomPhase.reveal:
        _next();
      case RoomPhase.over:
        _again();
      case RoomPhase.question:
        break;
    }
  }

  /// Итог раунда сам сменится дальше через [partyAutoNext]; на кнопке
  /// «Дальше» и на телефонах — отсчёт.
  void _startAutoNext() {
    _stopAutoNext();
    _room.countdown(partyAutoNext);
    _autoNext = Timer(partyAutoNext, () {
      if (mounted && _room.phase == RoomPhase.reveal) _next();
    });
    _autoTick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  void _stopAutoNext() {
    _autoNext?.cancel();
    _autoTick?.cancel();
    _autoNext = null;
    _autoTick = null;
  }

  void _ask() {
    _stopAutoNext();
    final q = _questions[_room.round];
    // Ответ — число вместо «?»: телефоны вводят его, вариантов нет.
    final lang = L10n.of(context).lang;
    _room.ask(partyQuestion(q, lang));
    final total = partySecondsFor(q);
    _left = total;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _left -= 1);
      if (partyHintDue(total, _left)) {
        _room.showHint(q.hint.of(lang), translations: partyHints(q));
      }
      if (_left <= 0) _reveal();
    });
  }

  void _reveal() {
    if (_room.phase != RoomPhase.question) return;
    _timer?.cancel();
    _room.reveal();
    _startAutoNext();
    _focusAction();
  }

  void _next() {
    _stopAutoNext();
    if (_room.round >= _questions.length) {
      _room.finish();
      setState(() => _cheers++);
      _focusAction();
    } else {
      _ask();
    }
  }

  void _again() {
    _stopAutoNext();
    _room.restart();
    setState(() => _questions = _pick());
    _focusAction();
  }

  void _focusAction() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _actionFocus.requestFocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final body = switch ((_starting, _url, _room.phase)) {
      (true, _, _) => _Message(text: l.connectStarting, busy: true),
      (false, null, _) => _Message(
        text: l.connectNoWifi,
        action: MintButton(
          key: const Key('retry'),
          label: l.retry,
          icon: Icons.refresh_rounded,
          autofocus: true,
          onPressed: _start,
        ),
      ),
      (_, final url?, RoomPhase.lobby) => _lobby(l, url),
      (_, _, RoomPhase.question) => _question(l),
      (_, _, RoomPhase.reveal) => _revealView(l),
      (_, _, RoomPhase.over) => _over(l),
    };
    // Итоги игры — праздничный залп на весь экран.
    return Confetti(
      trigger: _cheers,
      count: 130,
      child: PageFrame(
        title: 'vnxAIRconnect · vnxMATH',
        maxWidth: 1120,
        // Всю игру в углу — адрес и QR: кто случайно вышел, вернётся.
        trailing: _url != null && _room.phase != RoomPhase.lobby
            ? RejoinButton(url: _url!)
            : null,
        child: body,
      ),
    );
  }

  Widget _lobby(L10n l, String url) {
    final screen = MediaQuery.sizeOf(context);
    final qr = LayoutBuilder(
      builder: (context, c) {
        // Код — сколько позволяет колонка и высота экрана (с местом под адрес
        // в рамке): на тусклом
        // проекторе камера читает крупные модули.
        final side = math.max(
          160.0,
          math.min(c.maxWidth - 24, screen.height - 206),
        );
        return Glass(
          key: const Key('qr'),
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              QrView(data: qrAddress(url), size: side),
              const SizedBox(height: 10),
              PartyAddress(key: const Key('url'), url: url, look: partyLook),
              if (!_c.verified) ...[
                const SizedBox(height: 6),
                Text(
                  l.connectUnverified,
                  key: const Key('unverified'),
                  textAlign: TextAlign.center,
                  style: font(13, 600, color: Palette.amber),
                ),
              ],
            ],
          ),
        );
      },
    );
    final ready = _room.players.isNotEmpty;
    final right = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.connectHowTo, style: font(17, 800)),
        const SizedBox(height: 6),
        for (final step in [
          l.connectStep1,
          l.connectStep2,
          l.connectStep3,
          l.connectStep4,
        ])
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(step, style: font(14, 500)),
          ),
        const SizedBox(height: 14),
        Text(
          l.playersOf(_room.players.length, _room.maxPlayers),
          style: font(18, 800),
        ),
        const SizedBox(height: 8),
        if (ready)
          _Chips(
            names: [for (final p in _room.players) (p.name, false)],
            host: _room.host?.name,
          )
        else
          Text(l.noPlayersYet, style: font(15, 500, color: Palette.textDim)),
        const SizedBox(height: 14),
        if (_room.host case final host?) ...[
          const SizedBox(height: 4),
          Text(
            l.hostStarts(host.name),
            key: const Key('host-starts'),
            style: font(14, 600, color: Palette.amber),
          ),
          const SizedBox(height: 14),
        ],
        // Пока никого нет, кнопка не горит: сначала телефоны.
        MintButton(
          key: const Key('start-party'),
          label: ready ? l.startGame : l.waitingPlayers,
          icon: ready
              ? Icons.play_arrow_rounded
              : Icons.hourglass_empty_rounded,
          autofocus: ready,
          focusNode: _actionFocus,
          onPressed: ready ? _begin : null,
        ),
        const SizedBox(height: 10),
        Text(
          l.phoneRequests(_c.requests),
          key: const Key('requests'),
          style: font(13, 600, color: Palette.textDim),
        ),
        if (!ready) ...[
          const SizedBox(height: 4),
          Text(l.noRequestsHint, style: font(12, 500, color: Palette.textDim)),
        ],
      ],
    );
    return _TwoColumns(left: qr, right: right);
  }

  Widget _header(L10n l, {Widget? trailing}) => Row(
    children: [
      Expanded(
        child: Text(
          l.roundOf(_room.round, _questions.length),
          style: font(16, 800, color: Palette.textDim),
        ),
      ),
      ?trailing,
    ],
  );

  Widget _question(L10n l) {
    final answered = _room.answers.length;
    final total = _room.players.where((p) => p.connected).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Сколько ответили — рядом с часами: на телевизоре длинный вопрос
        // не сталкивает эту строку за нижний край.
        Row(
          children: [
            Expanded(
              child: Text(
                l.roundOf(_room.round, _questions.length),
                style: font(16, 800, color: Palette.textDim),
              ),
            ),
            Flexible(
              child: Text(
                l.answeredOf(answered, total),
                key: const Key('answered'),
                textAlign: TextAlign.right,
                style: font(15, 700, color: Palette.textDim),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              key: const Key('party-clock'),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: _left <= 5
                    ? Palette.error.withValues(alpha: 0.18)
                    : Palette.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _left <= 5 ? Palette.error : Palette.stroke,
                ),
              ),
              child: Text('$_left', style: font(18, 800)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _RiddleView(puzzle: _q, input: ''),
        if (_room.hint case final hint?) ...[
          const SizedBox(height: 10),
          Container(
            key: const Key('party-hint'),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Palette.amber.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Palette.amber.withValues(alpha: 0.5)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.lightbulb_outline_rounded,
                  color: Palette.amber,
                  size: 22,
                ),
                const SizedBox(width: 10),
                Expanded(child: Text('${l.hint}: $hint', style: font(16, 700))),
              ],
            ),
          ),
        ],
        const SizedBox(height: 10),
        Text(
          l.typeOnPhone,
          textAlign: TextAlign.center,
          style: font(16, 700, color: Palette.mintLight),
        ),
        const SizedBox(height: 12),
        _Chips(
          host: _room.host?.name,
          names: [
            for (final p in _room.players)
              (p.name, _room.answers.containsKey(p.id)),
          ],
        ),
      ],
    );
  }

  /// Итог раунда. На телевизоре — в две колонки: слева вопрос с верным
  /// ответом, справа кто был первым, очки и разбор. Так итог всегда на
  /// экране, каким бы длинным ни был вопрос.
  Widget _revealView(L10n l) {
    final r = _room.last!;
    final first = r.first;
    final question = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(l),
        const SizedBox(height: 10),
        _RiddleView(puzzle: _q, input: '${_q.answer}'),
      ],
    );
    final result = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PartyGlow(
          look: partyLook,
          child: Glass(
            key: const Key('round-result'),
            highlight: first != null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  first == null
                      ? l.nobodyCorrect
                      : l.firstCorrect(first.name, r.correct.first.$2),
                  style: font(
                    20,
                    800,
                    color: first == null ? Palette.error : Palette.amber,
                  ),
                ),
                const SizedBox(height: 10),
                _Scores(room: _room, points: r.points),
                const SizedBox(height: 12),
                Text(_q.solution.of(l.lang), style: font(15, 500)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        MintButton(
          key: const Key('party-next'),
          label: switch ((
            _room.round >= _questions.length ? l.finalResults : l.next,
            _room.nextIn,
          )) {
            (final label, final s?) => l.withSeconds(label, s),
            (final label, null) => label,
          },
          icon: Icons.arrow_forward_rounded,
          focusNode: _actionFocus,
          onPressed: _next,
        ),
        if (_room.host case final host?) ...[
          const SizedBox(height: 8),
          Text(
            l.hostNext(host.name),
            key: const Key('host-next'),
            textAlign: TextAlign.center,
            style: font(14, 600, color: Palette.textDim),
          ),
        ],
      ],
    );
    return _TwoColumns(left: question, right: result);
  }

  Widget _over(L10n l) {
    final top = _room.standings.isEmpty ? null : _room.standings.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PartyGlow(
          look: partyLook,
          child: Glass(
            highlight: true,
            child: Column(
              children: [
                const Icon(
                  Icons.emoji_events_rounded,
                  color: Palette.amber,
                  size: 48,
                ),
                const SizedBox(height: 8),
                Text(
                  top == null ? l.finalResults : l.winner(top.name),
                  key: const Key('winner'),
                  textAlign: TextAlign.center,
                  style: font(26, 800),
                ),
                const SizedBox(height: 14),
                _Scores(room: _room),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        MintButton(
          key: const Key('party-again'),
          label: l.playAgain,
          icon: Icons.replay_rounded,
          focusNode: _actionFocus,
          onPressed: _again,
        ),
        const SizedBox(height: 10),
        GhostButton(
          key: const Key('party-leave'),
          label: l.leaveGame,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ],
    );
  }
}

/// Таблица очков — общая для серии: медали по общим очкам, прибавка за
/// раунд, строки плавно переезжают на новые места.
class _Scores extends StatelessWidget {
  const _Scores({required this.room, this.points});

  final PartyRoom room;
  final Map<int, int>? points;

  @override
  Widget build(BuildContext context) => PartyLeaderboard(
    room: room,
    look: partyLook,
    points: points,
    pointsShort: L10n.of(context).pointsShort,
  );
}

/// Имена игроков плашками; отметка — уже ответил.
class _Chips extends StatelessWidget {
  const _Chips({required this.names, this.host});

  final List<(String, bool)> names;

  /// Имя ведущего — со звёздочкой.
  final String? host;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final (name, done) in names)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: done
                ? Palette.mint.withValues(alpha: 0.16)
                : Palette.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: done ? Palette.mint : Palette.stroke),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (done) ...[
                const Icon(Icons.check_rounded, color: Palette.mint, size: 16),
                const SizedBox(width: 4),
              ],
              if (name == host) ...[
                const Icon(Icons.star_rounded, color: Palette.amber, size: 16),
                const SizedBox(width: 4),
              ],
              Text(name, style: font(15, 700)),
            ],
          ),
        ),
    ],
  );
}

/// На широком экране (ТВ) — две колонки, на узком — одна под другой.
class _TwoColumns extends StatelessWidget {
  const _TwoColumns({required this.left, required this.right});

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      if (c.maxWidth >= 520) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: left),
            // Между колонками — воздух: на телевизоре они не слипаются.
            SizedBox(width: c.maxWidth >= 900 ? 44 : 28),
            Expanded(child: right),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [left, const SizedBox(height: 18), right],
      );
    },
  );
}

class _Message extends StatelessWidget {
  const _Message({required this.text, this.busy = false, this.action});

  final String text;
  final bool busy;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Glass(
    child: Column(
      children: [
        if (busy) ...[
          const SizedBox(
            width: 32,
            height: 32,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
          const SizedBox(height: 14),
        ],
        Text(text, textAlign: TextAlign.center, style: font(17, 600)),
        if (action != null) ...[const SizedBox(height: 16), action!],
      ],
    ),
  );
}

/// Загадка на общем экране: условие и сама задача; в итоге раунда вместо
/// «?» стоит верное число. Задача ужимается, чтобы итог не уходил за край.
class _RiddleView extends StatelessWidget {
  const _RiddleView({required this.puzzle, required this.input});

  final Puzzle puzzle;
  final String input;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final screen = MediaQuery.sizeOf(context);
    return Glass(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            puzzle.task.of(l.lang),
            textAlign: TextAlign.center,
            style: font(17, 700),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, c) => ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: math.max(160, screen.height * 0.5),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                // Не уже, чем задаче нужно: на узком экране она целиком
                // ужимается, а не вылезает за край.
                child: SizedBox(
                  width: math.max(c.maxWidth, 520),
                  child: PuzzleView(puzzle: puzzle, input: input),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

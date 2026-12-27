import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnx_connect/deck.dart';

/// Прогресс игрока. Хранится только на устройстве.
class Progress extends ChangeNotifier {
  Progress(this._prefs, this.total)
    : _solved = _read(_prefs, _solvedKey),
      _hinted = _read(_prefs, _hintedKey),
      _times = _readTimes(_prefs),
      _seen = [...?_prefs.getStringList(_seenKey)],
      _dailyDay = _prefs.getInt(_dailyDayKey),
      _dailyRight = _prefs.getBool(_dailyRightKey) ?? false,
      _streak = _prefs.getInt(_streakKey) ?? 0;

  static const _solvedKey = 'solved';
  static const _hintedKey = 'hinted';
  static const _timesKey = 'times';
  static const _seenKey = 'party-seen';
  static const _dailyDayKey = 'daily-day';
  static const _dailyRightKey = 'daily-right';
  static const _streakKey = 'daily-streak';

  int? _dailyDay;
  bool _dailyRight;
  int _streak;

  /// Загадка этого дня уже пройдена — разгадана сама или с показанным
  /// ответом.
  bool dailyDone(int day) => _dailyDay == day;

  /// Последняя пройденная загадка дня разгадана без показанного ответа.
  bool get dailyRight => _dailyRight;

  /// Дней подряд с разгаданной загадкой. Серия жива, если разгадана
  /// сегодняшняя или вчерашняя.
  int streakOn(int day) {
    if (_dailyDay == null || !_dailyRight) return 0;
    return (_dailyDay == day || _dailyDay == day - 1) ? _streak : 0;
  }

  /// Записать загадку дня: засчитывается один раз в день. [right] — без
  /// показанного ответа (подсказка с правилом серию не рвёт).
  Future<void> recordDaily(int day, {required bool right}) async {
    if (_dailyDay == day) return;
    final continues = _dailyDay == day - 1 && _dailyRight;
    _streak = right ? (continues ? _streak + 1 : 1) : 0;
    _dailyDay = day;
    _dailyRight = right;
    notifyListeners();
    await _prefs.setInt(_dailyDayKey, day);
    await _prefs.setBool(_dailyRightKey, right);
    await _prefs.setInt(_streakKey, _streak);
  }

  List<String> _seen;

  /// Загадки, которые уже были в vnxAIRconnect (номера уровней, от давних к
  /// свежим): следующая игра берёт сначала невиденные.
  List<String> get partySeen => List.unmodifiable(_seen);

  Future<void> markPartySeen(Iterable<String> ids) async {
    _seen = rememberSeen(_seen, ids);
    await _prefs.setStringList(_seenKey, _seen);
  }

  /// Лучшее время каждого уровня, мс («уровень:мс»).
  final Map<int, int> _times;

  static Map<int, int> _readTimes(SharedPreferences p) => {
    for (final s in p.getStringList(_timesKey) ?? const <String>[])
      if (s.split(':') case [final a, final b]
          when int.tryParse(a) != null && int.tryParse(b) != null)
        int.parse(a): int.parse(b),
  };

  /// Лучшее время решения уровня или `null`, если его ещё не засекали.
  int? bestMs(int level) => _times[level];

  /// Записать время решения. `true` — побит прежний рекорд уровня (первое
  /// решение рекордом не считается: сравнивать не с чем).
  Future<bool> recordTime(int level, int ms) async {
    final old = _times[level];
    if (old != null && old <= ms) return false;
    _times[level] = ms;
    await _prefs.setStringList(_timesKey, [
      for (final e in _times.entries) '${e.key}:${e.value}',
    ]);
    return old != null;
  }

  final SharedPreferences _prefs;
  final int total;
  final Set<int> _solved;
  final Set<int> _hinted;

  static Set<int> _read(SharedPreferences p, String key) =>
      {for (final s in p.getStringList(key) ?? const <String>[]) ?int.tryParse(s)};

  int get solvedCount => _solved.length;

  bool isSolved(int level) => _solved.contains(level);

  /// Решён с подсказкой или с показанным ответом.
  bool usedHint(int level) => _hinted.contains(level);

  /// Открыт первый уровень и каждый, перед которым всё решено подряд, —
  /// плюс один следующий.
  bool isUnlocked(int level) => level <= firstUnsolved;

  /// Первый нерешённый уровень; total — если решены все.
  int get firstUnsolved {
    for (var i = 0; i < total; i++) {
      if (!_solved.contains(i)) return i;
    }
    return total;
  }

  bool get allSolved => firstUnsolved >= total;

  Future<void> markSolved(int level) async {
    if (_solved.add(level)) {
      notifyListeners();
      await _prefs.setStringList(_solvedKey, [for (final i in _solved) '$i']);
    }
  }

  Future<void> markHinted(int level) async {
    if (_hinted.add(level)) {
      notifyListeners();
      await _prefs.setStringList(_hintedKey, [for (final i in _hinted) '$i']);
    }
  }

  /// Решённые уровни, по порядку.
  List<int> get solvedLevels => _solved.toList()..sort();

  /// Уровни с подсказкой, по порядку.
  List<int> get hintedLevels => _hinted.toList()..sort();

  /// Добавляет прогресс с другого устройства (облако Telegram в batmGAMES).
  /// Прогресс только растёт, поэтому объединение множеств ничего не теряет.
  /// Номера вне игры отбрасываются. Возвращает true, если что-то добавилось.
  Future<bool> merge(Iterable<int> solved, Iterable<int> hinted) async {
    bool valid(int i) => i >= 0 && i < total;
    final addSolved = solved.where(valid).where((i) => !_solved.contains(i)).toList();
    final addHinted = hinted.where(valid).where((i) => !_hinted.contains(i)).toList();
    if (addSolved.isEmpty && addHinted.isEmpty) return false;
    _solved.addAll(addSolved);
    _hinted.addAll(addHinted);
    notifyListeners();
    await _prefs.setStringList(_solvedKey, [for (final i in _solved) '$i']);
    await _prefs.setStringList(_hintedKey, [for (final i in _hinted) '$i']);
    return true;
  }

  Future<void> reset() async {
    _solved.clear();
    _hinted.clear();
    _times.clear();
    notifyListeners();
    await _prefs.remove(_solvedKey);
    await _prefs.remove(_hintedKey);
    await _prefs.remove(_timesKey);
  }
}

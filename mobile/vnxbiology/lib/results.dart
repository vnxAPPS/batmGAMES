import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnx_connect/deck.dart';

import 'logic/session.dart';

/// Результаты игрока. Хранятся только на устройстве.
class Results extends ChangeNotifier {
  Results(this._prefs)
    : _best = _load(_prefs),
      _tests = _prefs.getInt(_testsKey) ?? 0,
      _dailyDay = _prefs.getInt(_dailyDayKey),
      _dailyRight = _prefs.getBool(_dailyRightKey) ?? false,
      _streak = _prefs.getInt(_streakKey) ?? 0,
      _seen = [...?_prefs.getStringList(_seenKey)];

  static Map<Mode, int> _load(SharedPreferences prefs) {
    final map = <Mode, int>{};
    for (final m in Mode.values) {
      final v = prefs.getInt('best-${m.name}');
      if (v != null) map[m] = v;
    }
    return map;
  }

  static const _testsKey = 'tests';
  static const _dailyDayKey = 'daily-day';
  static const _dailyRightKey = 'daily-right';
  static const _streakKey = 'daily-streak';
  static const _seenKey = 'seen';

  final SharedPreferences _prefs;
  final Map<Mode, int> _best;
  int _tests;
  int? _dailyDay;
  bool _dailyRight;
  int _streak;
  List<String> _seen;

  /// Вопросы, которые уже выпадали в викторинах и в vnxAIRconnect, от давних
  /// к свежим: следующая игра берёт сначала невиденные.
  List<String> get seen => List.unmodifiable(_seen);

  Future<void> markSeen(Iterable<String> ids) async {
    _seen = rememberSeen(_seen, ids);
    await _prefs.setStringList(_seenKey, _seen);
  }

  /// Новая викторина режима без повторов; её вопросы сразу уходят в
  /// историю.
  TestSession freshTest(Mode mode) {
    final s = TestSession.random(mode, null, _seen);
    markSeen([for (final q in s.questions) q.id]);
    return s;
  }

  int? best(Mode m) => _best[m];

  /// Лучший результат по всем режимам.
  int? get bestOverall => _best.values.isEmpty
      ? null
      : _best.values.reduce((a, b) => a > b ? a : b);

  Map<Mode, int> get bests => Map.unmodifiable(_best);
  int get testsTaken => _tests;

  /// Записывает результат викторины; true — это новый рекорд режима.
  Future<bool> recordTest(Mode mode, int score) async {
    final old = _best[mode];
    final isBest = old == null || score > old;
    if (isBest) _best[mode] = score;
    _tests += 1;
    notifyListeners();
    await _prefs.setInt(_testsKey, _tests);
    if (isBest) await _prefs.setInt('best-${mode.name}', score);
    return isBest;
  }

  /// Загадка этого дня уже разгадана (или пройдена с ответом).
  bool dailyDone(int day) => _dailyDay == day;
  bool get dailyRight => _dailyRight;

  /// Серия дней подряд с верной загадкой; на сегодня — если вчерашняя или
  /// сегодняшняя загадка решена верно.
  int streakOn(int day) {
    if (_dailyDay == null || !_dailyRight) return 0;
    return (_dailyDay == day || _dailyDay == day - 1) ? _streak : 0;
  }

  /// Ответ на загадку дня засчитывается один раз — по первой попытке.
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

  /// Результаты с другого устройства (облако Telegram на batmGAMES): по
  /// каждому режиму берём больший.
  Future<bool> merge(Map<String, int> best) async {
    var changed = false;
    for (final e in best.entries) {
      final m = Mode.byName(e.key);
      if (m == null) continue;
      final old = _best[m];
      if (old == null || e.value > old) {
        _best[m] = e.value;
        changed = true;
        await _prefs.setInt('best-${m.name}', e.value);
      }
    }
    if (changed) notifyListeners();
    return changed;
  }
}

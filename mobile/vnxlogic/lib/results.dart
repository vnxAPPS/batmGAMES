import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnx_connect/deck.dart';

import 'logic/session.dart';

/// Результаты игрока. Хранятся только на устройстве.
class Results extends ChangeNotifier {
  Results(this._prefs)
    : _best = _prefs.getInt(_bestKey),
      _tests = _prefs.getInt(_testsKey) ?? 0,
      _history = [
        for (final s in _prefs.getStringList(_historyKey) ?? const <String>[])
          ?int.tryParse(s),
      ],
      _trained = {...?_prefs.getStringList(_trainedKey)},
      _seen = [...?_prefs.getStringList(_seenKey)];

  static const _bestKey = 'best';
  static const _testsKey = 'tests';
  static const _historyKey = 'history';
  static const _trainedKey = 'trained';
  static const _seenKey = 'seen';

  final SharedPreferences _prefs;
  int? _best;
  int _tests;
  final List<int> _history;
  final Set<String> _trained;
  List<String> _seen;

  /// Вопросы, которые уже выпадали в тестах и в vnxAIRconnect, от давних к
  /// свежим: следующая игра берёт сначала невиденные.
  List<String> get seen => List.unmodifiable(_seen);

  /// Новый тест без повторов; его вопросы сразу уходят в историю.
  TestSession freshTest() {
    final s = TestSession.random(null, _seen);
    markSeen([for (final q in s.questions) q.id]);
    return s;
  }

  Future<void> markSeen(Iterable<String> ids) async {
    _seen = rememberSeen(_seen, ids);
    await _prefs.setStringList(_seenKey, _seen);
  }

  int? get best => _best;
  int get testsTaken => _tests;

  /// Последние результаты, новые в конце (не больше 10).
  List<int> get history => List.unmodifiable(_history);

  bool trained(String id) => _trained.contains(id);
  Set<String> get trainedIds => Set.unmodifiable(_trained);

  /// Записывает результат теста; true — это новый рекорд.
  Future<bool> recordTest(int score) async {
    final isBest = _best == null || score > _best!;
    if (isBest) _best = score;
    _tests += 1;
    _history.add(score);
    if (_history.length > 10) _history.removeAt(0);
    notifyListeners();
    await _prefs.setInt(_testsKey, _tests);
    await _prefs.setStringList(_historyKey, [for (final s in _history) '$s']);
    if (isBest) await _prefs.setInt(_bestKey, score);
    return isBest;
  }

  Future<void> markTrained(String id) async {
    if (_trained.add(id)) {
      notifyListeners();
      await _prefs.setStringList(_trainedKey, _trained.toList());
    }
  }

  /// Результаты с другого устройства (облако Telegram на batmGAMES): лучший
  /// результат — больший, пройденные вопросы — объединение.
  Future<bool> merge({int? best, Iterable<String> trained = const []}) async {
    var changed = false;
    if (best != null && (_best == null || best > _best!)) {
      _best = best;
      changed = true;
      await _prefs.setInt(_bestKey, best);
    }
    final before = _trained.length;
    _trained.addAll(trained);
    if (_trained.length != before) {
      changed = true;
      await _prefs.setStringList(_trainedKey, _trained.toList());
    }
    if (changed) notifyListeners();
    return changed;
  }
}

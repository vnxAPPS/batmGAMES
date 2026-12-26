// «Загадка дня»: на десять лет вперёд каждая верна, решается однозначно,
// ни один день не повторяет другой и не совпадает с уровнем.
import 'package:flutter_test/flutter_test.dart';
import 'package:vnxmath/puzzles/daily.dart';
import 'package:vnxmath/puzzles/levels.dart';

import 'puzzle_check.dart';

void main() {
  const days = 3650;

  test('номер дня — по местной дате, с 26 декабря 2026', () {
    expect(Daily.dayNumber(DateTime(2026, 12, 26, 0, 1)), 1);
    expect(Daily.dayNumber(DateTime(2026, 12, 26, 23, 59)), 1);
    expect(Daily.dayNumber(DateTime(2026, 12, 27, 0, 0)), 2);
    expect(Daily.dayNumber(DateTime(2027, 12, 26)), 366);
    // Часы устройства отстают — всё равно первая загадка, а не ошибка.
    expect(Daily.dayNumber(DateTime(2026, 1, 1)), 1);
  });

  test('каждая загадка дня верна и решается однозначно', () {
    for (var d = 1; d <= days; d++) {
      // Полный перебор фигур — на первые два года, дальше выборка.
      checkPuzzle(Daily.puzzleFor(d), 'день $d',
          exhaustive: d <= 730 || d % 25 == 0);
    }
  });

  test('десять лет без повторов и без совпадений с уровнями', () {
    final levelKeys = {for (final p in levels) puzzleSignature(p)};
    final seen = <String, int>{};
    for (var d = 1; d <= days; d++) {
      final key = puzzleSignature(Daily.puzzleFor(d));
      expect(levelKeys.contains(key), isFalse, reason: 'день $d = уровень');
      expect(seen[key], isNull, reason: 'день $d повторяет день ${seen[key]}');
      seen[key] = d;
    }
  });

  test('соседние дни — разные виды загадок', () {
    for (var d = 1; d < 400; d++) {
      expect(Daily.puzzleFor(d).runtimeType,
          isNot(Daily.puzzleFor(d + 1).runtimeType), reason: 'день $d');
    }
  });

  test('одна и та же загадка при каждом запросе', () {
    expect(puzzleSignature(Daily.puzzleFor(42)),
        puzzleSignature(Daily.puzzleFor(42)));
  });
}

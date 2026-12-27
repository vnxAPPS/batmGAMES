// Проверка каждого уровня исполнением его правила (test/puzzle_check.dart).
import 'package:flutter_test/flutter_test.dart';
import 'package:vnxmath/puzzles/daily.dart';
import 'package:vnxmath/puzzles/levels.dart';
import 'package:vnxmath/puzzles/model.dart';

import 'puzzle_check.dart';

void main() {
  test('уровней 100', () {
    expect(levels, hasLength(100));
  });

  test('каждый уровень верен и решается однозначно', () {
    for (final (i, p) in levels.indexed) {
      checkPuzzle(p, 'уровень ${i + 1}');
    }
  });

  test('ни один уровень не повторяет другой', () {
    final seen = <String, int>{};
    for (final (i, p) in levels.indexed) {
      final key = puzzleSignature(p);
      expect(seen[key], isNull,
          reason: 'уровень ${i + 1} совпадает с уровнем ${(seen[key] ?? 0) + 1}');
      seen[key] = i;
    }
  });

  test('склонение «раза/раз» в подсказках', () {
    expect(const MulRule(2).hint.ru, contains('в 2 раза'));
    expect(const MulRule(5).hint.ru, contains('в 5 раз '));
    expect(const MulRule(12).hint.ru, contains('в 12 раз '));
    expect(const MulRule(22).hint.ru, contains('в 22 раза'));
  });

  test('подсказки новых правил', () {
    expect(const InterleaveRule(2, -3).hint.ru, contains('+2'));
    expect(const InterleaveRule(2, -3).hint.en, contains('−3'));
    expect(const GrowingMulRule(2).hint.ru, contains('×2, ×3, ×4'));
  });
}

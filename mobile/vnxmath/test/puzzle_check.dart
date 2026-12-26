// Общая проверка загадки исполнением её правила — для уровней и для
// «загадки дня»: видимые числа подчиняются правилу, ответ из него следует, а
// задача решается однозначно. Ошибка в загадке хуже любого бага в коде:
// игрок решит верно, а игра скажет «неверно».
import 'package:flutter_test/flutter_test.dart';
import 'package:vnxmath/puzzles/model.dart';

/// [exhaustive] — перебирать значения фигур от 1 до 30 (долго; для
/// тысяч загадок дня хватает выборки).
void checkPuzzle(Puzzle p, String where, {bool exhaustive = true}) {
  expect(p.answer, greaterThan(0), reason: where);
  expect(p.answer, lessThan(10000), reason: where);
  checkTexts(p, where);
  switch (p) {
    case SequencePuzzle():
      _sequence(p, where);
    case TrianglePuzzle():
      _triangle(p, where);
    case GridPuzzle():
      _grid(p, where);
    case ShapesPuzzle():
      _shapes(p, where, exhaustive: exhaustive);
    case PyramidPuzzle():
      _pyramid(p, where);
  }
}

void checkTexts(Puzzle p, String where) {
  // Задание, подсказка, объяснение и разбор есть на всех трёх языках, и ни
  // один текст не обрывается на многоточии: тестировщики принимали его за
  // не влезший текст.
  for (final t in [p.task, p.hint, p.explanation, p.solution]) {
    for (final text in t.all) {
      expect(text.trim(), isNotEmpty, reason: where);
      expect(text.trimRight().endsWith('…') || text.trimRight().endsWith('...'),
          isFalse, reason: '$where: «$text»');
    }
  }
  for (final text in p.solution.all) {
    expect(text, contains('${p.answer}'), reason: where);
  }
  // Турецкий текст — не копия английского.
  for (final t in [p.task, p.hint]) {
    expect(t.tr, isNot(t.en), reason: where);
  }
}

void _sequence(SequencePuzzle p, String where) {
  final q = p.items.indexOf(null);
  expect(q, isNot(-1), reason: '$where: нет «?»');
  expect(p.items.where((x) => x == null), hasLength(1), reason: where);
  final seq = [for (final x in p.items) x ?? p.answer];
  for (var k = p.rule.seeds; k < seq.length; k++) {
    expect(seq[k], p.rule.next(seq.sublist(0, k)),
        reason: '$where, число №${k + 1}');
  }
  for (final x in seq) {
    expect(x, greaterThan(0), reason: '$where: в ряду не только натуральные');
  }
  expect(p.items.length - 1, greaterThanOrEqualTo(3),
      reason: '$where: мало чисел, чтобы угадать правило');
  // Правило видно хотя бы по двум шагам после заданных чисел.
  expect(p.items.length - 1 - p.rule.seeds, greaterThanOrEqualTo(2),
      reason: '$where: правило не по чему проверить');
}

void _triangle(TrianglePuzzle p, String where) {
  final examples = p.tris.where((t) => t.center != null).toList();
  final unknown = p.tris.where((t) => t.center == null).toList();
  expect(unknown, hasLength(1), reason: where);
  expect(examples.length, greaterThanOrEqualTo(2), reason: where);
  for (final t in examples) {
    expect(p.rule.apply(t.top, t.left, t.right), t.center, reason: where);
  }
  final u = unknown.single;
  expect(p.rule.apply(u.top, u.left, u.right), p.answer, reason: where);
  // Любое другое правило из набора, подходящее к примерам, обязано давать
  // тот же ответ: иначе у задачи два верных решения.
  for (final other in TriRules.all) {
    final fits =
        examples.every((t) => other.apply(t.top, t.left, t.right) == t.center);
    if (fits) {
      expect(other.apply(u.top, u.left, u.right), p.answer,
          reason: '$where: неоднозначно (${other.hint.ru})');
    }
  }
}

void _grid(GridPuzzle p, String where) {
  List<List<int?>> lines(List<List<int?>> c) => p.byColumns
      ? [for (var col = 0; col < 3; col++) [for (var r = 0; r < 3; r++) c[r][col]]]
      : c;
  final ls = lines(p.cells);
  expect(ls.expand((l) => l).where((x) => x == null), hasLength(1),
      reason: where);
  final complete = ls.where((l) => !l.contains(null)).toList();
  final open = ls.singleWhere((l) => l.contains(null));
  expect(open.indexOf(null), 2, reason: '$where: «?» должен быть результатом');
  for (final l in complete) {
    expect(p.rule.apply(l[0]!, l[1]!), l[2], reason: where);
    expect(l[2], greaterThan(0), reason: where);
  }
  expect(p.rule.apply(open[0]!, open[1]!), p.answer, reason: where);
  for (final other in GridRules.all) {
    final fits = complete.every((l) => other.apply(l[0]!, l[1]!) == l[2]);
    if (fits) {
      expect(other.apply(open[0]!, open[1]!), p.answer,
          reason: '$where: неоднозначно (${other.hint.ru})');
    }
  }
}

void _shapes(ShapesPuzzle p, String where, {required bool exhaustive}) {
  final last = p.equations.last;
  expect(last.right, isNull, reason: where);
  for (final e in p.equations.take(p.equations.length - 1)) {
    expect(e.evaluate(p.values), e.right, reason: where);
  }
  expect(last.evaluate(p.values), p.answer, reason: where);
  if (!exhaustive) return;

  // Перебор всех значений фигур от 1 до 30: решения уравнений, кроме
  // последнего, должны давать один и тот же ответ.
  final shapes = p.values.keys.toList();
  final answers = <int>{};
  final given = p.equations.take(p.equations.length - 1).toList();
  void search(int k, Map<Shape, int> v) {
    if (k == shapes.length) {
      if (given.every((e) => e.evaluate(v) == e.right)) {
        final a = last.evaluate(v);
        if (a != null) answers.add(a);
      }
      return;
    }
    for (var x = 1; x <= 30; x++) {
      v[shapes[k]] = x;
      search(k + 1, v);
    }
    v.remove(shapes[k]);
  }

  search(0, {});
  expect(answers, {p.answer}, reason: where);
}

void _pyramid(PyramidPuzzle p, String where) {
  expect(p.visible.contains(p.question), isFalse, reason: where);
  // Решатель повторяет рассуждение игрока: блок известен, если известны оба
  // под ним, либо он сам и один из соседей под ним.
  final known = <Cell, int>{for (final c in p.visible) c: p.full[c.$1][c.$2]};
  var progress = true;
  while (progress) {
    progress = false;
    for (var r = 1; r < p.height; r++) {
      for (var c = 0; c < p.height - r; c++) {
        final top = (r, c), a = (r - 1, c), b = (r - 1, c + 1);
        void put(Cell cell, int v) {
          if (!known.containsKey(cell)) {
            known[cell] = v;
            progress = true;
          }
        }

        if (known.containsKey(a) && known.containsKey(b)) {
          put(top, known[a]! + known[b]!);
        }
        if (known.containsKey(top) && known.containsKey(a)) {
          put(b, known[top]! - known[a]!);
        }
        if (known.containsKey(top) && known.containsKey(b)) {
          put(a, known[top]! - known[b]!);
        }
      }
    }
  }
  expect(known[p.question], p.answer, reason: where);
  for (final e in known.entries) {
    expect(e.value, p.full[e.key.$1][e.key.$2], reason: where);
  }
  for (final row in p.full) {
    for (final x in row) {
      expect(x, greaterThan(0), reason: where);
    }
  }
}

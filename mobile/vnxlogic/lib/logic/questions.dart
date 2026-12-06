// Вопросы vnxLOGIC.
//
// Каждый вопрос хранит не только текст и варианты, но и правило, по которому
// получен ответ. verify() исполняет правило: ответ должен из него следовать,
// варианты — различаться, а другое разумное правило не должно давать другой
// ответ. Тесты прогоняют verify() для всего банка (test/bank_test.dart).

import 'figures.dart';

/// Строка на двух языках интерфейса.
class Tr {
  const Tr(this.ru, this.en);

  /// Одна и та же строка на обоих языках (числа, коды).
  const Tr.same(String s) : ru = s, en = s;

  final String ru;
  final String en;

  String of(bool ru) => ru ? this.ru : en;
}

enum Category { sequence, matrix, oddOne, syllogism, knights, order, cipher }

sealed class Option {
  const Option();
}

class FigureOption extends Option {
  const FigureOption(this.figure);
  final Figure figure;
}

class TextOption extends Option {
  const TextOption(this.text);
  final Tr text;
}

sealed class Question {
  const Question({required this.id, required this.difficulty});

  /// Постоянный id: по нему хранится прогресс тренировки.
  final String id;

  /// 1 — лёгкий, 2 — средний, 3 — трудный.
  final int difficulty;

  Category get category;

  /// Что сделать.
  Tr get prompt;

  List<Option> get options;

  /// Номер верного варианта.
  int get answer;

  /// Разбор: почему верен именно этот ответ.
  Tr get explanation;

  /// Ошибки вопроса; пустой список — вопрос корректен.
  List<String> verify();
}

/// Стабильный сдвиг вариантов по id, чтобы верный ответ не стоял всегда
/// на одном месте, а порядок не менялся от запуска к запуску.
int _rotation(String id, int n) =>
    id.codeUnits.fold<int>(7, (a, c) => (a * 31 + c) % 1000003) % n;

List<T> _rotate<T>(List<T> list, int by) => [
  ...list.skip(by),
  ...list.take(by),
];

List<Figure> _distinctFigures(
  Figure answer,
  Iterable<Figure> candidates,
  int need,
) {
  final out = <Figure>[];
  for (final f in candidates) {
    if (f.count < 1 || f.count > 5) continue;
    if (f.looksLike(answer) || out.any(f.looksLike)) continue;
    out.add(f);
    if (out.length == need) break;
  }
  return out;
}

const _shapeRu = {
  Shape.circle: 'круг',
  Shape.square: 'квадрат',
  Shape.triangle: 'треугольник',
  Shape.star: 'звезда',
  Shape.hexagon: 'шестиугольник',
  Shape.arrow: 'стрелка',
};
const _shapeEn = {
  Shape.circle: 'circle',
  Shape.square: 'square',
  Shape.triangle: 'triangle',
  Shape.star: 'star',
  Shape.hexagon: 'hexagon',
  Shape.arrow: 'arrow',
};
const _fillRu = {
  Fill.empty: 'пустая',
  Fill.half: 'наполовину',
  Fill.full: 'закрашенная',
};
const _fillEn = {Fill.empty: 'empty', Fill.half: 'half', Fill.full: 'full'};

// ── Ряд фигур ──────────────────────────────────────────────────────────────

/// Ряд из четырёх фигур: каждый шаг поворачивает фигуру, меняет число фигур,
/// заливку и форму по циклу. Найти пятую.
class SequenceQuestion extends Question {
  const SequenceQuestion({
    required super.id,
    required super.difficulty,
    required this.start,
    this.dTurn = 0,
    this.dCount = 0,
    this.fills,
    this.shapes,
  });

  final Figure start;
  final int dTurn;
  final int dCount;
  final List<Fill>? fills;
  final List<Shape>? shapes;

  @override
  Category get category => Category.sequence;

  Figure item(int i) => Figure(
    shapes?[i % shapes!.length] ?? start.shape,
    count: start.count + dCount * i,
    fill: fills?[i % fills!.length] ?? start.fill,
    turn: ((start.turn + dTurn * i) % 8 + 8) % 8,
  );

  List<Figure> get shown => [for (var i = 0; i < 4; i++) item(i)];

  Figure get next => item(4);

  List<Figure> get _distractors {
    final a = next;
    final fillsAll = Fill.values;
    final shapesAll = Shape.values;
    return _distinctFigures(a, [
      if (dTurn != 0) a.copyWith(turn: (a.turn + dTurn) % 8),
      if (dTurn != 0) a.copyWith(turn: ((a.turn - 2 * dTurn) % 8 + 8) % 8),
      a.copyWith(count: a.count + (dCount >= 0 ? 1 : -1)),
      a.copyWith(count: a.count - (dCount >= 0 ? 1 : -1)),
      a.copyWith(fill: fillsAll[(a.fill.index + 1) % 3]),
      a.copyWith(turn: (a.turn + 2) % 8),
      a.copyWith(shape: shapesAll[(a.shape.index + 1) % shapesAll.length]),
      a.copyWith(fill: fillsAll[(a.fill.index + 2) % 3]),
    ], 3);
  }

  List<Figure> get _ordered =>
      _rotate([next, ..._distractors], _rotation(id, 4));

  @override
  List<Option> get options => [for (final f in _ordered) FigureOption(f)];

  @override
  int get answer => _ordered.indexWhere((f) => f.looksLike(next));

  @override
  Tr get prompt =>
      const Tr('Какая фигура следующая?', 'Which figure comes next?');

  @override
  Tr get explanation {
    final ru = <String>[];
    final en = <String>[];
    if (dTurn != 0) {
      final deg = 45 * dTurn.abs();
      final cw = dTurn > 0;
      ru.add(
        '${start.shape == Shape.arrow ? 'стрелка' : 'фигура'} поворачивается на $deg° ${cw ? 'по часовой стрелке' : 'против часовой стрелки'}',
      );
      en.add(
        'the ${start.shape == Shape.arrow ? 'arrow' : 'figure'} turns $deg° ${cw ? 'clockwise' : 'anticlockwise'}',
      );
    }
    if (dCount != 0) {
      final n = dCount.abs();
      const ruWords = {1: 'одну', 2: 'две', 3: 'три'};
      const enWords = {1: 'one', 2: 'two', 3: 'three'};
      final r = ruWords[n] ?? '$n';
      final e = enWords[n] ?? '$n';
      ru.add(
        dCount > 0
            ? 'фигур становится на $r больше'
            : 'фигур становится на $r меньше',
      );
      en.add(
        dCount > 0
            ? 'there ${n == 1 ? 'is' : 'are'} $e more ${n == 1 ? 'figure' : 'figures'}'
            : 'there ${n == 1 ? 'is' : 'are'} $e ${n == 1 ? 'figure' : 'figures'} fewer',
      );
    }
    if (fills != null) {
      ru.add(
        'заливка идёт по кругу: ${fills!.map((f) => _fillRu[f]).join(' → ')}',
      );
      en.add('the fill cycles: ${fills!.map((f) => _fillEn[f]).join(' → ')}');
    }
    if (shapes != null) {
      ru.add(
        'формы идут по кругу: ${shapes!.map((s) => _shapeRu[s]).join(' → ')}',
      );
      en.add(
        'the shapes cycle: ${shapes!.map((s) => _shapeEn[s]).join(' → ')}',
      );
    }
    return Tr(
      'С каждым шагом ${ru.join(', ')}. Пятая фигура — ещё один такой шаг.',
      'With every step ${en.join(', ')}. The fifth figure is one more such step.',
    );
  }

  @override
  List<String> verify() {
    final errors = <String>[];
    for (var i = 0; i <= 4; i++) {
      final c = item(i).count;
      if (c < 1 || c > 5) errors.add('$id: item $i has $c figures');
    }
    for (var i = 0; i < 4; i++) {
      if (item(i).looksLike(item(i + 1))) {
        errors.add('$id: steps $i and ${i + 1} look the same');
      }
    }
    if (_distractors.length < 3) errors.add('$id: not enough distinct options');
    final opts = _ordered;
    if (opts.where((f) => f.looksLike(next)).length != 1) {
      errors.add('$id: answer not exactly once');
    }
    for (var i = 0; i < opts.length; i++) {
      for (var j = i + 1; j < opts.length; j++) {
        if (opts[i].looksLike(opts[j])) {
          errors.add('$id: options $i and $j look the same');
        }
      }
    }
    return errors;
  }
}

// ── Матрица 3×3 ────────────────────────────────────────────────────────────

enum RuleKind { constant, byRow, byCol, cyclePlus, cycleMinus }

/// Как свойство клетки зависит от строки r и столбца c.
class AttrRule<T> {
  const AttrRule(this.kind, this.values);

  final RuleKind kind;
  final List<T> values;

  T at(int r, int c) => switch (kind) {
    RuleKind.constant => values[0],
    RuleKind.byRow => values[r],
    RuleKind.byCol => values[c],
    RuleKind.cyclePlus => values[(r + c) % 3],
    RuleKind.cycleMinus => values[((c - r) % 3 + 3) % 3],
  };
}

/// Какие значения в пустой клетке допускают простые правила, которые
/// объясняют восемь видимых клеток. Должно быть ровно одно значение.
Set<T> predictions<T>(T? Function(int r, int c) cell) {
  final out = <T>{};
  final known = <(int, int)>[
    for (var r = 0; r < 3; r++)
      for (var c = 0; c < 3; c++)
        if (!(r == 2 && c == 2)) (r, c),
  ];
  bool fits(T? Function(int, int) rule) =>
      known.every((k) => rule(k.$1, k.$2) == cell(k.$1, k.$2));
  T? v(int r, int c) => cell(r, c);
  // Одно значение везде.
  if (fits((_, _) => v(0, 0))) out.add(v(0, 0) as T);
  // Одинаково в строке / в столбце.
  if (fits((r, _) => v(r, 0))) out.add(v(2, 0) as T);
  if (fits((_, c) => v(0, c))) out.add(v(0, 2) as T);
  // Циклический сдвиг по диагоналям.
  if (fits((r, c) => v(0, (r + c) % 3))) out.add(v(0, 1) as T);
  if (fits((r, c) => v(0, ((c - r) % 3 + 3) % 3))) out.add(v(0, 0) as T);
  // Каждое значение по одному разу в строке (латинский квадрат).
  final rowSets = [
    for (var r = 0; r < 2; r++) {v(r, 0), v(r, 1), v(r, 2)},
  ];
  if (rowSets.every((s) => s.length == 3) &&
      rowSets[0].containsAll(rowSets[1])) {
    final missing = rowSets[0].difference({v(2, 0), v(2, 1)});
    if (missing.length == 1) out.add(missing.single as T);
  }
  final colSets = [
    for (var c = 0; c < 2; c++) {v(0, c), v(1, c), v(2, c)},
  ];
  if (colSets.every((s) => s.length == 3) &&
      colSets[0].containsAll(colSets[1])) {
    final missing = colSets[0].difference({v(0, 2), v(1, 2)});
    if (missing.length == 1) out.add(missing.single as T);
  }
  return out;
}

class MatrixQuestion extends Question {
  const MatrixQuestion({
    required super.id,
    required super.difficulty,
    required this.shape,
    required this.count,
    required this.fill,
  });

  final AttrRule<Shape> shape;
  final AttrRule<int> count;
  final AttrRule<Fill> fill;

  @override
  Category get category => Category.matrix;

  Figure cell(int r, int c) =>
      Figure(shape.at(r, c), count: count.at(r, c), fill: fill.at(r, c));

  Figure get missing => cell(2, 2);

  List<Figure> get _distractors {
    final a = missing;
    final shapes = {
      for (var r = 0; r < 3; r++)
        for (var c = 0; c < 3; c++) shape.at(r, c),
    }.toList();
    final counts = {
      for (var r = 0; r < 3; r++)
        for (var c = 0; c < 3; c++) count.at(r, c),
    }.toList();
    final fills = {
      for (var r = 0; r < 3; r++)
        for (var c = 0; c < 3; c++) fill.at(r, c),
    }.toList();
    return _distinctFigures(a, [
      for (final s in shapes) a.copyWith(shape: s),
      for (final n in counts) a.copyWith(count: n),
      for (final f in fills) a.copyWith(fill: f),
      a.copyWith(count: a.count + 1),
      a.copyWith(fill: Fill.values[(a.fill.index + 1) % 3]),
      a.copyWith(shape: Shape.values[(a.shape.index + 1) % 5]),
    ], 3);
  }

  List<Figure> get _ordered =>
      _rotate([missing, ..._distractors], _rotation(id, 4));

  @override
  List<Option> get options => [for (final f in _ordered) FigureOption(f)];

  @override
  int get answer => _ordered.indexWhere((f) => f.looksLike(missing));

  @override
  Tr get prompt =>
      const Tr('Что стоит на месте «?»', 'What goes in place of “?”');

  @override
  Tr get explanation {
    String partRu(RuleKind k, String what, String whatGen) => switch (k) {
      RuleKind.constant => '$what везде одинаковая',
      RuleKind.byRow => 'в каждой строке одна $what',
      RuleKind.byCol => 'в каждом столбце одна $what',
      RuleKind.cyclePlus || RuleKind.cycleMinus =>
        'в каждой строке и столбце все три $whatGen по разу',
    };
    String partEn(RuleKind k, String what, String whats) => switch (k) {
      RuleKind.constant => 'the $what is the same everywhere',
      RuleKind.byRow => 'each row keeps one $what',
      RuleKind.byCol => 'each column keeps one $what',
      RuleKind.cyclePlus ||
      RuleKind.cycleMinus => 'every row and column has all three $whats once',
    };
    String countRu(RuleKind k) => switch (k) {
      RuleKind.constant => 'число фигур везде одинаковое',
      RuleKind.byRow => 'в каждой строке одинаковое число фигур',
      RuleKind.byCol => 'в каждом столбце одинаковое число фигур',
      RuleKind.cyclePlus || RuleKind.cycleMinus =>
        'в каждой строке и столбце все три количества фигур по разу',
    };
    String countEn(RuleKind k) => switch (k) {
      RuleKind.constant => 'the number of figures is the same everywhere',
      RuleKind.byRow => 'each row keeps one number of figures',
      RuleKind.byCol => 'each column keeps one number of figures',
      RuleKind.cyclePlus || RuleKind.cycleMinus =>
        'every row and column has each of the three counts once',
    };
    final ru = [
      if (shape.kind != RuleKind.constant) partRu(shape.kind, 'форма', 'формы'),
      if (count.kind != RuleKind.constant) countRu(count.kind),
      if (fill.kind != RuleKind.constant)
        partRu(fill.kind, 'заливка', 'заливки'),
    ];
    final en = [
      if (shape.kind != RuleKind.constant)
        partEn(shape.kind, 'shape', 'shapes'),
      if (count.kind != RuleKind.constant) countEn(count.kind),
      if (fill.kind != RuleKind.constant) partEn(fill.kind, 'fill', 'fills'),
    ];
    return Tr(
      'Смотрим на свойства по отдельности: ${ru.join('; ')}. Всем этим условиям отвечает только один вариант.',
      'Look at each property separately: ${en.join('; ')}. Only one option meets all of them.',
    );
  }

  @override
  List<String> verify() {
    final errors = <String>[];
    Figure? at(int r, int c) => (r == 2 && c == 2) ? null : cell(r, c);
    final ps = predictions<Shape>((r, c) => at(r, c)?.shape);
    final pc = predictions<int>((r, c) => at(r, c)?.count);
    final pf = predictions<Fill>((r, c) => at(r, c)?.fill);
    void check<T>(String what, Set<T> p, T expected) {
      if (p.isEmpty) {
        errors.add('$id: no simple rule explains the $what');
      } else if (p.length > 1) {
        errors.add('$id: $what is ambiguous: $p');
      } else if (p.single != expected) {
        errors.add('$id: $what rule gives ${p.single}, not $expected');
      }
    }

    check('shape', ps, missing.shape);
    check('count', pc, missing.count);
    check('fill', pf, missing.fill);
    for (var r = 0; r < 3; r++) {
      for (var c = 0; c < 3; c++) {
        final n = cell(r, c).count;
        if (n < 1 || n > 3) errors.add('$id: cell $r,$c has $n figures');
      }
    }
    if (_distractors.length < 3) errors.add('$id: not enough distinct options');
    final opts = _ordered;
    for (var i = 0; i < opts.length; i++) {
      for (var j = i + 1; j < opts.length; j++) {
        if (opts[i].looksLike(opts[j])) {
          errors.add('$id: options $i and $j look the same');
        }
      }
    }
    return errors;
  }
}

// ── Лишнее ─────────────────────────────────────────────────────────────────

/// Свойства фигуры, по которым ищут лишнюю.
final Map<String, Object Function(Figure)> figureTraits = {
  'shape': (f) => f.shape,
  'count': (f) => f.count,
  'fill': (f) => f.fill,
  'countParity': (f) => f.count.isEven,
  'diagonal': (f) => f.visibleTurn.isOdd,
};

/// Номера элементов, которые одно свойство выделяет: у всех остальных оно
/// одинаковое, а у этого — другое.
Set<int> singledOut<T>(List<T> items, Object Function(T) trait) {
  final values = items.map(trait).toList();
  final out = <int>{};
  for (var i = 0; i < values.length; i++) {
    final rest = [
      for (var j = 0; j < values.length; j++)
        if (j != i) values[j],
    ];
    if (rest.toSet().length == 1 && values[i] != rest.first) out.add(i);
  }
  return out;
}

class OddFigureQuestion extends Question {
  const OddFigureQuestion({
    required super.id,
    required super.difficulty,
    required this.items,
    required this.odd,
    required this.trait,
    required this.explanation,
  });

  final List<Figure> items;
  final int odd;

  /// Свойство из [figureTraits], которым отличается лишняя фигура.
  final String trait;

  @override
  final Tr explanation;

  @override
  Category get category => Category.oddOne;

  @override
  Tr get prompt =>
      const Tr('Какая фигура лишняя?', 'Which figure is the odd one out?');

  @override
  List<Option> get options => [for (final f in items) FigureOption(f)];

  @override
  int get answer => odd;

  @override
  List<String> verify() {
    final errors = <String>[];
    if (!singledOut(items, figureTraits[trait]!).contains(odd)) {
      errors.add('$id: $trait does not single out item $odd');
    }
    figureTraits.forEach((name, t) {
      final s = singledOut(items, t);
      if (s.any((i) => i != odd)) {
        errors.add('$id: $name singles out ${s.difference({odd})} instead');
      }
    });
    return errors;
  }
}

bool _isPrime(int n) {
  if (n < 2) return false;
  for (var d = 2; d * d <= n; d++) {
    if (n % d == 0) return false;
  }
  return true;
}

bool _isSquare(int n) {
  for (var k = 0; k * k <= n; k++) {
    if (k * k == n) return true;
  }
  return false;
}

/// Свойства чисел, которые человек проверяет первыми.
final Map<String, Object Function(int)> numberTraits = {
  'even': (n) => n.isEven,
  'prime': _isPrime,
  'square': _isSquare,
  'squarePlusOne': (n) => _isSquare(n - 1),
  'mult3': (n) => n % 3 == 0,
  'mult5': (n) => n % 5 == 0,
};

class OddNumberQuestion extends Question {
  const OddNumberQuestion({
    required super.id,
    required super.difficulty,
    required this.items,
    required this.odd,
    required this.trait,
    required this.explanation,
  });

  final List<int> items;
  final int odd;
  final String trait;

  @override
  final Tr explanation;

  @override
  Category get category => Category.oddOne;

  @override
  Tr get prompt =>
      const Tr('Какое число лишнее?', 'Which number is the odd one out?');

  @override
  List<Option> get options => [
    for (final n in items) TextOption(Tr.same('$n')),
  ];

  @override
  int get answer => odd;

  @override
  List<String> verify() {
    final errors = <String>[];
    if (!singledOut(items, numberTraits[trait]!).contains(odd)) {
      errors.add('$id: $trait does not single out item $odd');
    }
    numberTraits.forEach((name, t) {
      final s = singledOut(items, t);
      if (s.any((i) => i != odd)) {
        errors.add('$id: $name singles out ${s.difference({odd})} instead');
      }
    });
    if (items.toSet().length != items.length) {
      errors.add('$id: repeated numbers');
    }
    return errors;
  }
}

// ── Силлогизмы ─────────────────────────────────────────────────────────────

/// Выдуманное существо: чтобы отвечать по логике, а не по знанию мира.
class Term {
  const Term(this.ruOne, this.ruMany, this.enOne, this.enMany);
  final String ruOne, ruMany, enOne, enMany;
}

enum Quant { all, no, some, someNot }

class Stmt {
  const Stmt(this.q, this.x, this.y);
  final Quant q;
  final int x, y;

  Tr text(List<Term> t) {
    final a = t[x], b = t[y];
    return switch (q) {
      Quant.all => Tr(
        'Все ${a.ruMany} — ${b.ruMany}.',
        'All ${a.enMany} are ${b.enMany}.',
      ),
      Quant.no => Tr(
        'Ни один ${a.ruOne} — не ${b.ruOne}.',
        'No ${a.enOne} is a ${b.enOne}.',
      ),
      Quant.some => Tr(
        'Некоторые ${a.ruMany} — ${b.ruMany}.',
        'Some ${a.enMany} are ${b.enMany}.',
      ),
      Quant.someNot => Tr(
        'Некоторые ${a.ruMany} — не ${b.ruMany}.',
        'Some ${a.enMany} are not ${b.enMany}.',
      ),
    };
  }

  /// Истинно ли утверждение в модели: model — непустые области диаграммы
  /// Венна, каждая область — маска из трёх битов (принадлежность A, B, C).
  bool holds(Set<int> model) {
    bool inX(int m) => m & (1 << x) != 0;
    bool inY(int m) => m & (1 << y) != 0;
    return switch (q) {
      Quant.all => !model.any((m) => inX(m) && !inY(m)),
      Quant.no => !model.any((m) => inX(m) && inY(m)),
      Quant.some => model.any((m) => inX(m) && inY(m)),
      Quant.someNot => model.any((m) => inX(m) && !inY(m)),
    };
  }
}

enum Verdict { yes, no, cannotTell }

/// Перебирает все раскладки трёх множеств (256 моделей), где каждое
/// множество непусто, и смотрит на вывод в тех, где верны посылки.
Verdict? judge(List<Stmt> premises, Stmt conclusion) {
  var anyTrue = false, anyFalse = false;
  for (var bits = 0; bits < 256; bits++) {
    final model = {
      for (var m = 0; m < 8; m++)
        if (bits & (1 << m) != 0) m,
    };
    final allExist = [
      0,
      1,
      2,
    ].every((t) => model.any((m) => m & (1 << t) != 0));
    if (!allExist || !premises.every((p) => p.holds(model))) continue;
    if (conclusion.holds(model)) {
      anyTrue = true;
    } else {
      anyFalse = true;
    }
  }
  if (!anyTrue && !anyFalse) return null; // посылки противоречат друг другу
  if (anyTrue && anyFalse) return Verdict.cannotTell;
  return anyTrue ? Verdict.yes : Verdict.no;
}

const verdictOptions = [
  TextOption(Tr('Да, следует', 'Yes, it follows')),
  TextOption(Tr('Нет, это неверно', 'No, it is false')),
  TextOption(Tr('Нельзя сказать наверняка', 'Cannot tell for sure')),
];

class SyllogismQuestion extends Question {
  const SyllogismQuestion({
    required super.id,
    required super.difficulty,
    required this.terms,
    required this.premises,
    required this.conclusion,
    required this.verdict,
    required this.explanation,
  });

  final List<Term> terms;
  final List<Stmt> premises;
  final Stmt conclusion;
  final Verdict verdict;

  @override
  final Tr explanation;

  @override
  Category get category => Category.syllogism;

  List<Tr> get premiseTexts => [for (final p in premises) p.text(terms)];

  @override
  Tr get prompt {
    final c = conclusion.text(terms);
    return Tr(
      'Следует ли отсюда: «${c.ru.substring(0, c.ru.length - 1)}»?',
      'Does it follow that “${c.en.substring(0, c.en.length - 1)}”?',
    );
  }

  @override
  List<Option> get options => verdictOptions;

  @override
  int get answer => verdict.index;

  @override
  List<String> verify() {
    final got = judge(premises, conclusion);
    if (got == null) return ['$id: premises contradict each other'];
    return got == verdict ? [] : ['$id: expected $verdict, logic gives $got'];
  }
}

// ── Честные и лжецы ────────────────────────────────────────────────────────

sealed class Prop {
  const Prop();
  bool eval(List<bool> honest);
}

class Honest extends Prop {
  const Honest(this.who);
  final int who;
  @override
  bool eval(List<bool> h) => h[who];
}

class Liar extends Prop {
  const Liar(this.who);
  final int who;
  @override
  bool eval(List<bool> h) => !h[who];
}

class And extends Prop {
  const And(this.a, this.b);
  final Prop a, b;
  @override
  bool eval(List<bool> h) => a.eval(h) && b.eval(h);
}

class Or extends Prop {
  const Or(this.a, this.b);
  final Prop a, b;
  @override
  bool eval(List<bool> h) => a.eval(h) || b.eval(h);
}

class Same extends Prop {
  const Same(this.a, this.b);
  final int a, b;
  @override
  bool eval(List<bool> h) => h[a] == h[b];
}

class HonestCount extends Prop {
  const HonestCount(this.n);
  final int n;
  @override
  bool eval(List<bool> h) => h.where((x) => x).length == n;
}

class Claim {
  const Claim(this.speaker, this.prop, this.text);
  final int speaker;
  final Prop prop;
  final Tr text;
}

class KnightsQuestion extends Question {
  const KnightsQuestion({
    required super.id,
    required super.difficulty,
    required this.people,
    required this.claims,
    required this.choices,
    required this.answer,
    required this.explanation,
  });

  final List<Tr> people;
  final List<Claim> claims;

  /// Варианты ответа: подпись и раскладка «кто честный».
  final List<(Tr, List<bool>)> choices;

  @override
  final int answer;

  @override
  final Tr explanation;

  @override
  Category get category => Category.knights;

  @override
  Tr get prompt => const Tr('Кто из них честный?', 'Who is honest?');

  @override
  List<Option> get options => [for (final c in choices) TextOption(c.$1)];

  /// Раскладки, при которых каждый честный говорит правду, а лжец — ложь.
  List<List<bool>> get consistent {
    final n = people.length;
    final out = <List<bool>>[];
    for (var bits = 0; bits < (1 << n); bits++) {
      final h = [for (var i = 0; i < n; i++) bits & (1 << i) != 0];
      if (claims.every((c) => c.prop.eval(h) == h[c.speaker])) out.add(h);
    }
    return out;
  }

  @override
  List<String> verify() {
    final sols = consistent;
    if (sols.length != 1) return ['$id: ${sols.length} consistent assignments'];
    bool eq(List<bool> a, List<bool> b) =>
        a.length == b.length &&
        [for (var i = 0; i < a.length; i++) a[i] == b[i]].every((x) => x);
    final errors = <String>[];
    if (!eq(choices[answer].$2, sols.single)) {
      errors.add('$id: the answer is not the solution ${sols.single}');
    }
    for (var i = 0; i < choices.length; i++) {
      if (i != answer && eq(choices[i].$2, sols.single)) {
        errors.add('$id: option $i is also the solution');
      }
    }
    return errors;
  }
}

// ── Порядок ────────────────────────────────────────────────────────────────

sealed class Fact {
  const Fact();
  bool holds(List<int> pos); // pos[person] = место, 0 — первое
}

class Before extends Fact {
  const Before(this.a, this.b);
  final int a, b;
  @override
  bool holds(List<int> p) => p[a] < p[b];
}

class RightAfter extends Fact {
  const RightAfter(this.a, this.b);
  final int a, b;
  @override
  bool holds(List<int> p) => p[a] == p[b] + 1;
}

class At extends Fact {
  const At(this.a, this.place);
  final int a, place;
  @override
  bool holds(List<int> p) => p[a] == place;
}

class NotAtEnds extends Fact {
  const NotAtEnds(this.a, this.n);
  final int a, n;
  @override
  bool holds(List<int> p) => p[a] != 0 && p[a] != n - 1;
}

const cannotTell = TextOption(Tr('Нельзя определить', 'Cannot tell'));

class OrderQuestion extends Question {
  const OrderQuestion({
    required super.id,
    required super.difficulty,
    required this.people,
    required this.facts,
    required this.story,
    required this.ask,
    required this.place,
    required this.choices,
    required this.answer,
    required this.explanation,
  });

  final List<Tr> people;
  final List<Fact> facts;

  /// Условие задачи.
  final Tr story;

  /// Вопрос: «Кто третий?»
  final Tr ask;

  /// Какое место спрашивают, 0 — первое; -1 — последнее.
  final int place;

  /// Номера людей в вариантах; -1 — «Нельзя определить».
  final List<int> choices;

  @override
  final int answer;

  @override
  final Tr explanation;

  @override
  Category get category => Category.order;

  @override
  Tr get prompt => ask;

  @override
  List<Option> get options => [
    for (final c in choices) c < 0 ? cannotTell : TextOption(people[c]),
  ];

  Iterable<List<int>> _permutations(List<int> items) sync* {
    if (items.isEmpty) {
      yield [];
      return;
    }
    for (var i = 0; i < items.length; i++) {
      final rest = [...items]..removeAt(i);
      for (final p in _permutations(rest)) {
        yield [items[i], ...p];
      }
    }
  }

  /// Кто может стоять на спрошенном месте при всех условиях.
  Set<int> get possible {
    final n = people.length;
    final at = place < 0 ? n - 1 : place;
    final out = <int>{};
    for (final pos in _permutations([for (var i = 0; i < n; i++) i])) {
      if (facts.every((f) => f.holds(pos))) out.add(pos.indexOf(at));
    }
    return out;
  }

  @override
  List<String> verify() {
    final p = possible;
    if (p.isEmpty) return ['$id: facts contradict each other'];
    final expected = p.length == 1 ? p.single : -1;
    final errors = <String>[];
    if (choices[answer] != expected) {
      errors.add('$id: answer ${choices[answer]}, logic gives $expected ($p)');
    }
    if (choices.toSet().length != choices.length) {
      errors.add('$id: repeated options');
    }
    return errors;
  }
}

// ── Шифры ──────────────────────────────────────────────────────────────────

const ruAlphabet = 'АБВГДЕЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ';
const enAlphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

class Cipher {
  const Cipher({this.shift = 0, this.reverse = false, this.byPosition = false});

  /// Сдвиг каждой буквы по алфавиту.
  final int shift;

  /// Слово пишется задом наперёд (до сдвига).
  final bool reverse;

  /// Сдвиг растёт с номером буквы: 1-я на shift, 2-я на shift+1…
  final bool byPosition;

  String apply(String word, String alphabet) {
    final letters = reverse ? word.split('').reversed.toList() : word.split('');
    final n = alphabet.length;
    return [
      for (var i = 0; i < letters.length; i++)
        alphabet[((alphabet.indexOf(letters[i]) +
                        shift +
                        (byPosition ? i : 0)) %
                    n +
                n) %
            n],
    ].join();
  }

  List<Cipher> get neighbours => [
    Cipher(shift: shift + 1, reverse: reverse, byPosition: byPosition),
    Cipher(shift: shift - 1, reverse: reverse, byPosition: byPosition),
    Cipher(shift: shift, reverse: !reverse, byPosition: byPosition),
    Cipher(shift: shift, reverse: reverse, byPosition: !byPosition),
    Cipher(shift: shift + 2, reverse: reverse, byPosition: byPosition),
  ];

  Tr get describe {
    final ru = <String>[];
    final en = <String>[];
    if (reverse) {
      ru.add('слово пишется задом наперёд');
      en.add('the word is written backwards');
    }
    if (byPosition) {
      ru.add(
        'первая буква сдвигается по алфавиту на $shift, вторая — на ${shift + 1}, третья — на ${shift + 2}',
      );
      en.add(
        'the first letter moves $shift along the alphabet, the second ${shift + 1}, the third ${shift + 2}',
      );
    } else if (shift != 0) {
      final n = shift.abs();
      ru.add(switch ((shift > 0, n)) {
        (true, 1) => 'каждая буква заменяется на следующую по алфавиту',
        (false, 1) => 'каждая буква заменяется на предыдущую по алфавиту',
        (true, _) => 'каждая буква сдвигается по алфавиту на $n вперёд',
        (false, _) => 'каждая буква сдвигается по алфавиту на $n назад',
      });
      en.add(switch ((shift > 0, n)) {
        (true, 1) => 'each letter is replaced by the next one in the alphabet',
        (false, 1) =>
          'each letter is replaced by the previous one in the alphabet',
        (true, _) => 'each letter moves $n places forward in the alphabet',
        (false, _) => 'each letter moves $n places back in the alphabet',
      });
    }
    return Tr(ru.join(', затем '), en.join(', then '));
  }
}

class CipherQuestion extends Question {
  const CipherQuestion({
    required super.id,
    required super.difficulty,
    required this.cipher,
    required this.example,
    required this.query,
  });

  final Cipher cipher;

  /// Пример: слово, которое зашифровано на глазах у игрока.
  final Tr example;

  /// Что нужно зашифровать.
  final Tr query;

  @override
  Category get category => Category.cipher;

  Tr get exampleCoded => Tr(
    cipher.apply(example.ru, ruAlphabet),
    cipher.apply(example.en, enAlphabet),
  );

  Tr get queryCoded => Tr(
    cipher.apply(query.ru, ruAlphabet),
    cipher.apply(query.en, enAlphabet),
  );

  List<String> _variants(String word, String alphabet) {
    final right = cipher.apply(word, alphabet);
    final out = <String>[right];
    for (final c in cipher.neighbours) {
      final v = c.apply(word, alphabet);
      if (!out.contains(v)) out.add(v);
      if (out.length == 4) break;
    }
    return _rotate(out, _rotation(id, out.length));
  }

  @override
  List<Option> get options {
    final ru = _variants(query.ru, ruAlphabet);
    final en = _variants(query.en, enAlphabet);
    return [for (var i = 0; i < 4; i++) TextOption(Tr(ru[i], en[i]))];
  }

  @override
  int get answer => _variants(
    query.ru,
    ruAlphabet,
  ).indexOf(cipher.apply(query.ru, ruAlphabet));

  @override
  Tr get prompt =>
      Tr('Как зашифровать слово ${query.ru}?', 'How is ${query.en} encoded?');

  @override
  Tr get explanation {
    final d = cipher.describe;
    return Tr(
      'Правило шифра: ${d.ru}. ${example.ru} → ${exampleCoded.ru}, значит ${query.ru} → ${queryCoded.ru}.',
      'The rule: ${d.en}. ${example.en} → ${exampleCoded.en}, so ${query.en} → ${queryCoded.en}.',
    );
  }

  @override
  List<String> verify() {
    final errors = <String>[];
    for (final (word, alphabet) in [
      (example.ru, ruAlphabet),
      (query.ru, ruAlphabet),
      (example.en, enAlphabet),
      (query.en, enAlphabet),
    ]) {
      if (word.split('').any((ch) => !alphabet.contains(ch))) {
        errors.add('$id: "$word" has letters outside the alphabet');
      }
    }
    if (errors.isNotEmpty) return errors;
    final ru = _variants(query.ru, ruAlphabet);
    final en = _variants(query.en, enAlphabet);
    if (ru.length != 4 || en.length != 4) {
      errors.add('$id: not enough distinct options');
    }
    if (ru.indexOf(cipher.apply(query.ru, ruAlphabet)) !=
        en.indexOf(cipher.apply(query.en, enAlphabet))) {
      errors.add('$id: the answer sits at different places in ru and en');
    }
    if (example.ru.length != query.ru.length ||
        example.en.length != query.en.length) {
      errors.add('$id: example and query differ in length');
    }
    return errors;
  }
}

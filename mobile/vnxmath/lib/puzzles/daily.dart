// «Загадка дня» vnxMATH: каждый день новая, одна на всех — на телефоне,
// телевизоре и в batmGAMES. Загадку собирает генератор из номера дня, так
// что запас не кончается и ни один день не повторяет другой или уровень
// (проверяет test/daily_test.dart на десять лет вперёд).
import 'levels.dart';
import 'model.dart';

abstract final class Daily {
  /// День №1 — 26 декабря 2026 года.
  static final _start = DateTime.utc(2026, 12, 26);

  /// Номер дня по местной дате устройства (с 1): новая загадка — в
  /// полночь по часам игрока.
  static int dayNumber(DateTime now) {
    final local = DateTime.utc(now.year, now.month, now.day);
    final n = local.difference(_start).inDays + 1;
    return n < 1 ? 1 : n;
  }

  /// Загадки с первого дня по порядку и отпечатки всех, что уже были
  /// (вместе с уровнями): день берёт первую загадку, которой ещё не было.
  /// Так повторов нет вообще, а не только по счастливой случайности. Всё
  /// зависит лишь от номера дня, поэтому у всех загадки одинаковые.
  static final List<Puzzle> _days = [];
  static final Set<String> _used = {..._levelKeys};

  static Puzzle puzzleFor(int day) {
    final d = day < 1 ? 1 : day;
    while (_days.length < d) {
      _days.add(_generate(_days.length + 1));
    }
    return _days[d - 1];
  }

  /// Виды по кругу: каждый день не такой, как вчера.
  static const _kinds = [
    _Kind.sequence,
    _Kind.shapes,
    _Kind.grid,
    _Kind.pyramid,
    _Kind.triangle,
  ];

  static final Set<String> _levelKeys = {
    for (final p in levels) puzzleSignature(p),
  };

  static Puzzle _generate(int day) {
    final kind = _kinds[(day - 1) % _kinds.length];
    // Ряды — по очереди из перемешанного полного списка: вариантов у рядов
    // немного, и случайный выбор начал бы повторяться.
    if (kind == _Kind.sequence) {
      final list = _sequences;
      final start = (day - 1) ~/ _kinds.length;
      for (var j = start; j < start + list.length; j++) {
        final p = list[j % list.length];
        if (_used.add(puzzleSignature(p))) return p;
      }
      return list[start % list.length];
    }
    final r = _Rng(day);
    // Генератор пробует, пока не соберёт задачу по всем правилам.
    for (;;) {
      final p = switch (kind) {
        _Kind.shapes => _shapes(r),
        _Kind.grid => _grid(r),
        _Kind.pyramid => _pyramid(r),
        _ => _triangle(r),
      };
      if (p != null && _used.add(puzzleSignature(p))) return p;
    }
  }

  // --- Ряды ----------------------------------------------------------------

  /// Все ряды для загадки дня: каждое семейство правил перемешано, и
  /// семейства идут по кругу — день за днём разные правила. Около двух
  /// тысяч рядов: на десятки лет без повтора.
  static final List<SequencePuzzle> _sequences = _buildSequences();

  static List<SequencePuzzle> _buildSequences() {
    SequencePuzzle? make(SeqRule rule, List<int> seeds, int shown) {
      final seq = [...seeds.take(rule.seeds)];
      while (seq.length < shown + 1) {
        seq.add(rule.next(seq));
      }
      if (seq.any((x) => x <= 0 || x >= 1000)) return null;
      final p = SequencePuzzle([...seq.take(shown), null], rule, seq.last);
      return _levelKeys.contains(puzzleSignature(p)) ? null : p;
    }

    final families = <List<SequencePuzzle?>>[
      [
        for (var k = 3; k <= 15; k++)
          for (var a = 1; a <= 30; a++) make(AddRule(k), [a], 5),
      ],
      [
        for (var k = 2; k <= 9; k++)
          for (var a = 50; a <= 99; a++) make(AddRule(-k), [a], 5),
      ],
      [
        for (var k = 2; k <= 3; k++)
          for (var a = 1; a <= 12; a++) make(MulRule(k), [a], 4),
      ],
      [
        for (var f = 1; f <= 6; f++)
          for (var inc = 1; inc <= 3; inc++)
            for (var a = 1; a <= 15; a++) make(GrowingAddRule(f, inc), [a], 5),
      ],
      [
        for (var up = 4; up <= 9; up++)
          for (var down = 1; down < up; down++)
            for (var a = 1; a <= 12; a++)
              make(CycleRule([Step.add(up), Step.add(-down)]), [a], 6),
      ],
      [
        for (var c = 1; c <= 3; c++)
          for (var a = 1; a <= 5; a++)
            make(CycleRule([Step.mul(2), Step.add(c)]), [a], 6),
        for (final add in const [-1, 1, 2, 3])
          for (var a = 2; a <= 8; a++) make(MulAddRule(2, add), [a], 4),
        for (final add in const [-1, 1])
          for (var a = 1; a <= 4; a++) make(MulAddRule(3, add), [a], 4),
      ],
      [
        for (var a = 1; a <= 9; a++)
          for (var b = 1; b <= 9; b++) make(const FibRule(), [a, b], 6),
        for (var a = 1; a <= 3; a++)
          for (var b = 1; b <= 3; b++)
            for (var c = 1; c <= 3; c++) make(const TribRule(), [a, b, c], 6),
      ],
      [
        for (var e = 2; e <= 6; e++)
          for (final o in const [5, 10, -2, -3])
            for (var a = 1; a <= 12; a++)
              for (var b = 30; b <= 60; b += 3)
                make(InterleaveRule(e, o), [a, b], 6),
      ],
      [
        for (var a = 1; a <= 30; a++) make(const AddSquaresRule(), [a], 5),
        for (var f = 1; f <= 2; f++)
          for (var a = 1; a <= 3; a++) make(GrowingMulRule(f), [a], 4),
      ],
    ];
    final r = _Rng(20261226);
    final lists = [
      for (final f in families) r.shuffle([...f.whereType<SequencePuzzle>()]),
    ];
    final out = <SequencePuzzle>[];
    for (var i = 0; lists.any((l) => i < l.length); i++) {
      for (final l in lists) {
        if (i < l.length) out.add(l[i]);
      }
    }
    return out;
  }

  // --- Таблицы 3×3 ---------------------------------------------------------

  static GridPuzzle? _grid(_Rng r) {
    final rule = r.pick(GridRules.all);
    final pairs = [
      for (var i = 0; i < 3; i++) (r.range(1, 9), r.range(1, 9)),
    ];
    final results = [for (final (a, b) in pairs) rule.apply(a, b)];
    if (results.any((x) => x <= 0 || x >= 1000)) return null;
    // Правило должно читаться однозначно: другое правило, подходящее к двум
    // полным строкам, дало бы второй верный ответ.
    for (final other in GridRules.all) {
      final fits = [
        for (var i = 0; i < 2; i++) other.apply(pairs[i].$1, pairs[i].$2),
      ];
      if (fits[0] == results[0] &&
          fits[1] == results[1] &&
          other.apply(pairs[2].$1, pairs[2].$2) != results[2]) {
        return null;
      }
    }
    final lines = [
      for (var i = 0; i < 3; i++)
        <int?>[pairs[i].$1, pairs[i].$2, i == 2 ? null : results[i]],
    ];
    final byColumns = r.below(2) == 0;
    final cells = byColumns
        ? [
            for (var row = 0; row < 3; row++)
              [for (var col = 0; col < 3; col++) lines[col][row]],
          ]
        : lines;
    return GridPuzzle(cells, rule, results[2], byColumns: byColumns);
  }

  // --- Треугольники --------------------------------------------------------

  static TrianglePuzzle? _triangle(_Rng r) {
    final rule = r.pick(TriRules.all);
    final tris = [
      for (var i = 0; i < 3; i++) (r.range(1, 9), r.range(1, 9), r.range(1, 9)),
    ];
    final centers = [for (final (t, l, x) in tris) rule.apply(t, l, x)];
    if (centers.any((x) => x <= 0 || x >= 1000)) return null;
    for (final other in TriRules.all) {
      var fits = true;
      for (var i = 0; i < 2; i++) {
        final (t, l, x) = tris[i];
        if (other.apply(t, l, x) != centers[i]) fits = false;
      }
      final (t, l, x) = tris[2];
      if (fits && other.apply(t, l, x) != centers[2]) return null;
    }
    return TrianglePuzzle(
      [
        for (var i = 0; i < 3; i++)
          Tri(tris[i].$1, tris[i].$2, tris[i].$3, i == 2 ? null : centers[i]),
      ],
      rule,
      centers[2],
    );
  }

  // --- Пирамиды ------------------------------------------------------------

  static PyramidPuzzle? _pyramid(_Rng r) {
    final height = r.range(3, 5);
    final bottom = [for (var i = 0; i < height; i++) r.range(1, 9)];
    final cells = <Cell>[
      for (var row = 0; row < height; row++)
        for (var col = 0; col < height - row; col++) (row, col),
    ];
    final question = r.pick(cells);
    final visible = {...cells}..remove(question);
    // Прячем блоки по одному, пока «?» ещё выводится из видимых; на
    // подсказку оставляем один лишний блок — загадка дня средняя, не
    // самая трудная.
    final order = r.shuffle([...visible]);
    for (final c in order) {
      if (visible.length <= height + 1) break;
      visible.remove(c);
      if (!_deducible(height, bottom, visible, question)) visible.add(c);
    }
    final p = PyramidPuzzle(bottom, visible, question);
    return p.answer < 1000 ? p : null;
  }

  /// Выводится ли [question] из [visible] так, как рассуждает игрок.
  static bool _deducible(
    int height,
    List<int> bottom,
    Set<Cell> visible,
    Cell question,
  ) {
    final known = <Cell>{...visible};
    var progress = true;
    while (progress) {
      progress = false;
      for (var row = 1; row < height; row++) {
        for (var col = 0; col < height - row; col++) {
          final top = (row, col), a = (row - 1, col), b = (row - 1, col + 1);
          void put(Cell cell) {
            if (known.add(cell)) progress = true;
          }

          if (known.contains(a) && known.contains(b)) put(top);
          if (known.contains(top) && known.contains(a)) put(b);
          if (known.contains(top) && known.contains(b)) put(a);
        }
      }
    }
    return known.contains(question);
  }

  // --- Уравнения с фигурами ------------------------------------------------

  static const _symbols = {
    Shape.triangle: 'T',
    Shape.circle: 'C',
    Shape.square: 'S',
    Shape.star: 'R',
  };
  static const _marks = {
    Shape.triangle: '▲',
    Shape.circle: '●',
    Shape.square: '■',
    Shape.star: '★',
  };

  static ShapesPuzzle? _shapes(_Rng r) {
    final shapes = r.shuffle([...Shape.values]);
    final three = r.below(2) == 0;
    final a = shapes[0], b = shapes[1], c = shapes[2];
    final va = r.range(2, 9), vb = r.range(2, 9), vc = r.range(2, 9);
    final values = {a: va, b: vb, if (three) c: vc};
    String s(Shape x) => _symbols[x]!;
    final lines = <String>[];
    final Tr hint;
    // Первая строка даёт первую фигуру, каждая следующая — ещё одну.
    switch (r.below(3)) {
      case 0:
        final k = r.range(2, 4);
        lines.add('${List.filled(k, s(a)).join('+')}=${k * va}');
        hint = _chainHint(a);
      case 1:
        lines.add('${s(a)}*${s(a)}=${va * va}');
        hint = Tr(
          'Какое число, умноженное само на себя, даёт ${va * va}? Это '
              '${_marks[a]}. Дальше по цепочке',
          'Which number times itself makes ${va * va}? That is ${_marks[a]}. '
              'Then follow the chain',
          'Hangi sayı kendisiyle çarpılınca ${va * va} eder? O, '
              '${_marks[a]}. Sonra zinciri takip et',
        );
      default:
        if (va == vb) return null;
        final big = va > vb ? a : b, small = va > vb ? b : a;
        lines
          ..add('${s(a)}+${s(b)}=${va + vb}')
          ..add('${s(big)}-${s(small)}=${(va - vb).abs()}');
        hint = Tr(
          'Сумма ${_marks[a]} и ${_marks[b]} — ${va + vb}, а разность — '
              '${(va - vb).abs()}. Дальше по цепочке',
          '${_marks[a]} and ${_marks[b]} add up to ${va + vb} and differ by '
              '${(va - vb).abs()}. Then follow the chain',
          '${_marks[a]} ile ${_marks[b]} toplamı ${va + vb}, farkı '
              '${(va - vb).abs()}. Sonra zinciri takip et',
        );
    }
    if (lines.length == 1) {
      lines.add(r.below(2) == 0
          ? '${s(a)}+${s(b)}=${va + vb}'
          : '${s(a)}*${s(b)}=${va * vb}');
    }
    if (three) {
      lines.add(r.below(2) == 0
          ? '${s(b)}+${s(c)}=${vb + vc}'
          : '${s(c)}*${s(b)}=${vc * vb}');
    }
    final last = three
        ? r.pick([
            '${s(a)}*${s(b)}-${s(c)}',
            '${s(c)}*${s(c)}+${s(a)}',
            '${s(a)}+${s(b)}*${s(c)}',
            '${s(c)}*${s(a)}-${s(b)}',
          ])
        : r.pick([
            '${s(a)}*${s(b)}',
            '${s(b)}*${s(b)}-${s(a)}',
            '${s(a)}*${s(a)}+${s(b)}',
            '${s(a)}+${s(b)}*${s(b)}',
          ]);
    lines.add('$last=?');
    final eq = Equation.parse(lines.last);
    final answer = eq.evaluate(values);
    if (answer == null || answer <= 0 || answer >= 1000) return null;
    return ShapesPuzzle(lines, values, answer, hint);
  }

  static Tr _chainHint(Shape first) => Tr(
    'Начни с первой строки: она даёт ${_marks[first]}. Дальше по цепочке. '
        'Умножение — раньше сложения и вычитания',
    'Start with the first line: it gives ${_marks[first]}. Then follow the '
        'chain. Multiply before you add or subtract',
    'İlk satırdan başla: ${_marks[first]} değerini verir. Sonra zinciri '
        'takip et. Çarpma toplama ve çıkarmadan önce yapılır',
  );
}

enum _Kind { sequence, shapes, grid, pyramid, triangle }

/// Отпечаток загадки: одинаковые данные — одинаковый отпечаток. По нему
/// тесты ищут повторы среди уровней и дней.
String puzzleSignature(Puzzle p) => switch (p) {
  SequencePuzzle(:final items) => 'seq:${items.join(',')}',
  GridPuzzle(:final cells, :final byColumns) =>
    'grid:$byColumns:${cells.map((r) => r.join(',')).join(';')}',
  TrianglePuzzle(:final tris) =>
    'tri:${tris.map((t) => '${t.top},${t.left},${t.right},${t.center}').join(';')}',
  ShapesPuzzle(:final equations) => 'shapes:${[
    for (final e in equations)
      '${e.left.map((t) => tokenText(t, Lang.en)).join()}=${e.right ?? '?'}',
  ].join(';')}',
  PyramidPuzzle(:final bottom, :final visible, :final question) =>
    'pyr:${bottom.join(',')}:'
        '${(visible.toList()..sort((a, b) => a.$1 != b.$1 ? a.$1 - b.$1 : a.$2 - b.$2)).join(';')}'
        ':$question',
};

/// Простой генератор Парка — Миллера: одинаковые числа на любом
/// устройстве и в вебе (все произведения меньше 2⁵³), чего не обещает
/// `Random` с зерном.
class _Rng {
  _Rng(int day) : _s = (day * 7919 + 104729) % 2147483646 + 1 {
    for (var i = 0; i < 4; i++) {
      next();
    }
  }

  int _s;

  int next() => _s = (_s * 48271) % 2147483647;

  /// 0 … n−1.
  int below(int n) => next() % n;

  /// lo … hi включительно.
  int range(int lo, int hi) => lo + below(hi - lo + 1);

  T pick<T>(List<T> items) => items[below(items.length)];

  /// Перемешать на месте (Фишер — Йетс) и вернуть тот же список.
  List<T> shuffle<T>(List<T> items) {
    for (var i = items.length - 1; i > 0; i--) {
      final j = below(i + 1);
      final t = items[i];
      items[i] = items[j];
      items[j] = t;
    }
    return items;
  }
}

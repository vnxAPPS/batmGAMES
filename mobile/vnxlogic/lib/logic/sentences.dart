// Высказывания и их истинность.
//
// Две логики: высказываний (переменные, «и», «или», «не», «если…то») и
// категорическая («все», «ни один», «некоторые», «некоторые — не»). Для
// каждой перебираются все возможные миры, поэтому ответ на любой вопрос —
// следует ли вывод, могут ли два утверждения быть истинны вместе, какое
// утверждение отрицает данное — вычисляется, а не задаётся вручную.

import 'core.dart';

// ── Логика высказываний ─────────────────────────────────────────────────────

sealed class F {
  const F();
  bool eval(Map<String, bool> v);
  void collect(Set<String> out);
}

class V extends F {
  const V(this.name);
  final String name;
  @override
  bool eval(Map<String, bool> v) => v[name]!;
  @override
  void collect(Set<String> out) => out.add(name);
}

class Not extends F {
  const Not(this.f);
  final F f;
  @override
  bool eval(Map<String, bool> v) => !f.eval(v);
  @override
  void collect(Set<String> out) => f.collect(out);
}

class And extends F {
  const And(this.a, this.b);
  final F a, b;
  @override
  bool eval(Map<String, bool> v) => a.eval(v) && b.eval(v);
  @override
  void collect(Set<String> out) {
    a.collect(out);
    b.collect(out);
  }
}

class Or extends F {
  const Or(this.a, this.b);
  final F a, b;
  @override
  bool eval(Map<String, bool> v) => a.eval(v) || b.eval(v);
  @override
  void collect(Set<String> out) {
    a.collect(out);
    b.collect(out);
  }
}

/// «Если a, то b».
class Imp extends F {
  const Imp(this.a, this.b);
  final F a, b;
  @override
  bool eval(Map<String, bool> v) => !a.eval(v) || b.eval(v);
  @override
  void collect(Set<String> out) {
    a.collect(out);
    b.collect(out);
  }
}

// ── Категорическая логика ───────────────────────────────────────────────────

/// Понятие: существительное в единственном и множественном числе. В
/// турецком ещё форма сказуемого: «öğrenciler başarılıdır», а не «başarılı
/// öğrencidir» (по умолчанию совпадает с единственным числом).
class Term {
  const Term(
    this.ruOne,
    this.ruMany,
    this.enOne,
    this.enMany,
    this.trOne,
    this.trMany, [
    String? trPred,
  ]) : trPred = trPred ?? trOne;
  final String ruOne, ruMany, enOne, enMany, trOne, trMany, trPred;
}

/// Турецкая связка «-dır» по гармонии гласных: последняя гласная слова даёт
/// dır/dir/dur/dür, глухая согласная на конце — t (kitaptır, ziptir).
String trCopula(String word) {
  const vowels = 'aıoueiöü';
  final w = word.toLowerCase();
  final last = w.split('').lastWhere(vowels.contains, orElse: () => 'e');
  final v = switch (last) {
    'a' || 'ı' => 'ı',
    'o' || 'u' => 'u',
    'ö' || 'ü' => 'ü',
    _ => 'i',
  };
  final d = 'çfhkpsşt'.contains(w[w.length - 1]) ? 't' : 'd';
  return '$word$d${v}r';
}

enum Quant { all, no, some, someNot }

/// Категорическое утверждение «Q x — y» о понятиях с номерами x и y.
class Stmt {
  const Stmt(this.q, this.x, this.y);
  final Quant q;
  final int x, y;

  /// Истинно ли в модели: model — непустые области диаграммы Венна,
  /// область — маска битов (бит i — принадлежность понятию i).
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

  Stmt rename(int from, int to) =>
      Stmt(q, x == from ? to : x, y == from ? to : y);

  Tr text(List<Term> t) {
    final a = t[x], b = t[y];
    return switch (q) {
      Quant.all => Tr(
        'Все ${a.ruMany} — ${b.ruMany}.',
        'All ${a.enMany} are ${b.enMany}.',
        'Bütün ${a.trMany} ${trCopula(b.trPred)}.',
      ),
      Quant.no => Tr(
        'Ни один ${a.ruOne} не ${b.ruOne}.',
        'No ${a.enOne} is ${_article(b.enOne)}.',
        'Hiçbir ${a.trOne} ${b.trPred} değildir.',
      ),
      Quant.some => Tr(
        'Некоторые ${a.ruMany} — ${b.ruMany}.',
        'Some ${a.enMany} are ${b.enMany}.',
        'Bazı ${a.trMany} ${trCopula(b.trPred)}.',
      ),
      Quant.someNot => Tr(
        'Некоторые ${a.ruMany} — не ${b.ruMany}.',
        'Some ${a.enMany} are not ${b.enMany}.',
        'Bazı ${a.trMany} ${b.trPred} değildir.',
      ),
    };
  }
}

String _article(String noun) =>
    '${'aeiou'.contains(noun[0].toLowerCase()) ? 'an' : 'a'} $noun';

/// Все модели для n понятий, в которых каждое понятие непусто (так принято
/// в традиционной логике: о несуществующих вещах не рассуждают).
Iterable<Set<int>> models(int n) sync* {
  final regions = 1 << n;
  for (var bits = 1; bits < (1 << regions); bits++) {
    final model = {
      for (var m = 0; m < regions; m++)
        if (bits & (1 << m) != 0) m,
    };
    if ([for (var t = 0; t < n; t++) model.any((m) => m & (1 << t) != 0)]
        .every((x) => x)) {
      yield model;
    }
  }
}

// ── Высказывание любой из двух логик ────────────────────────────────────────

sealed class Sentence {
  const Sentence();
  Tr get text;
}

/// Высказывание с формулой; текст пишется вручную, формула — для проверки.
class PropSentence extends Sentence {
  const PropSentence(this.formula, this.text);
  final F formula;
  @override
  final Tr text;
}

/// Категорическое высказывание; текст строится из понятий.
class CatSentence extends Sentence {
  const CatSentence(this.stmt, this.terms, [this.wording]);
  final Stmt stmt;
  final List<Term> terms;

  /// Свой текст вместо построенного из понятий: «Не бывает фрюшек,
  /// которые не умеют свистеть» — это то же «Все фрюшки умеют свистеть».
  final Tr? wording;

  @override
  Tr get text => wording ?? stmt.text(terms);
}

/// Таблица истинности: для каждого возможного мира — истинность каждого
/// высказывания из списка. Высказывания должны быть одной логики.
List<List<bool>> truthTable(List<Sentence> ss) {
  if (ss.every((s) => s is PropSentence)) {
    final vars = <String>{};
    for (final s in ss) {
      (s as PropSentence).formula.collect(vars);
    }
    final names = vars.toList()..sort();
    return [
      for (var bits = 0; bits < (1 << names.length); bits++)
        () {
          final v = {
            for (var i = 0; i < names.length; i++)
              names[i]: bits & (1 << i) != 0,
          };
          return [for (final s in ss) (s as PropSentence).formula.eval(v)];
        }(),
    ];
  }
  if (ss.every((s) => s is CatSentence)) {
    final cs = ss.cast<CatSentence>();
    final n = cs.first.terms.length;
    return [
      for (final m in models(n)) [for (final s in cs) s.stmt.holds(m)],
    ];
  }
  throw ArgumentError('sentences of different logics');
}

/// Следует ли вывод (последний элемент) из посылок (остальные).
Verdict? judge(List<Sentence> premises, Sentence conclusion) {
  final rows = truthTable([...premises, conclusion]);
  var anyTrue = false, anyFalse = false;
  for (final r in rows) {
    if (!r.take(premises.length).every((x) => x)) continue;
    if (r.last) {
      anyTrue = true;
    } else {
      anyFalse = true;
    }
  }
  if (!anyTrue && !anyFalse) return null; // посылки несовместимы
  if (anyTrue && anyFalse) return Verdict.cannotTell;
  return anyTrue ? Verdict.yes : Verdict.no;
}

/// Следует ли вывод в категорической логике с n понятиями.
Verdict? judgeStmts(List<Stmt> premises, Stmt conclusion, int n) {
  var anyTrue = false, anyFalse = false;
  for (final m in models(n)) {
    if (!premises.every((p) => p.holds(m))) continue;
    if (conclusion.holds(m)) {
      anyTrue = true;
    } else {
      anyFalse = true;
    }
  }
  if (!anyTrue && !anyFalse) return null;
  if (anyTrue && anyFalse) return Verdict.cannotTell;
  return anyTrue ? Verdict.yes : Verdict.no;
}

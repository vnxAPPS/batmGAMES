// Типы вопросов vnxLOGIC. Каждый хранит не только текст, но и логическую
// структуру, по которой ответ вычисляется (verify()).

import 'core.dart';
import 'sentences.dart';

export 'core.dart';
export 'knights.dart';
export 'sentences.dart';

// ── Достаточное основание: следует ли вывод ────────────────────────────────

class InferenceQuestion extends Question {
  const InferenceQuestion({
    required super.id,
    required super.difficulty,
    required this.given,
    required this.conclusion,
    required this.verdict,
    required this.explanation,
  });

  final List<Sentence> given;
  final Sentence conclusion;
  final Verdict verdict;

  @override
  final Tr explanation;

  @override
  Category get category => Category.sufficientReason;

  @override
  List<Tr> get premises => [for (final s in given) s.text];

  @override
  Tr get prompt => Tr(
    'Следует ли отсюда: «${quote(conclusion.text.ru)}»?',
    'Does it follow that “${quote(conclusion.text.en)}”?',
    'Buradan “${quote(conclusion.text.tr)}” sonucu çıkar mı?',
  );

  @override
  List<TextOption> get options => verdictOptions;

  @override
  int get answer => verdict.index;

  @override
  List<String> verify() {
    final got = judge(given, conclusion);
    if (got == null) return ['$id: premises contradict each other'];
    return got == verdict ? [] : ['$id: expected $verdict, logic gives $got'];
  }
}

// ── Противоречие и исключённое третье: пары утверждений ────────────────────

/// Могут ли два утверждения быть одновременно истинными (закон
/// противоречия) или одновременно ложными (закон исключённого третьего).
class PairQuestion extends Question {
  const PairQuestion({
    required super.id,
    required super.difficulty,
    required this.a,
    required this.b,
    required this.bothFalse,
    required this.possible,
    required this.explanation,
  });

  final Sentence a, b;

  /// true — спрашиваем «могут ли оба быть ложными», false — «истинными».
  final bool bothFalse;

  /// Ожидаемый ответ: могут ли.
  final bool possible;

  @override
  final Tr explanation;

  @override
  Category get category =>
      bothFalse ? Category.excludedMiddle : Category.contradiction;

  @override
  List<Tr> get premises => [
    Tr('1. ${a.text.ru}', '1. ${a.text.en}', '1. ${a.text.tr}'),
    Tr('2. ${b.text.ru}', '2. ${b.text.en}', '2. ${b.text.tr}'),
  ];

  @override
  Tr get prompt => bothFalse
      ? const Tr(
          'Могут ли оба утверждения быть ложными одновременно?',
          'Can both statements be false at the same time?',
          'İki önerme aynı anda yanlış olabilir mi?',
        )
      : const Tr(
          'Могут ли оба утверждения быть истинными одновременно?',
          'Can both statements be true at the same time?',
          'İki önerme aynı anda doğru olabilir mi?',
        );

  @override
  List<TextOption> get options => yesNoOptions;

  @override
  int get answer => possible ? 0 : 1;

  bool get computed {
    final rows = truthTable([a, b]);
    return rows.any((r) => bothFalse ? (!r[0] && !r[1]) : (r[0] && r[1]));
  }

  @override
  List<String> verify() => computed == possible
      ? []
      : ['$id: expected possible=$possible, logic gives ${!possible}'];
}

// ── Исключённое третье: отрицание ──────────────────────────────────────────

/// Какое утверждение истинно ровно тогда, когда данное ложно.
class NegationQuestion extends Question {
  const NegationQuestion({
    required super.id,
    required super.difficulty,
    required this.statement,
    required this.choices,
    required this.explanation,
  });

  final Sentence statement;
  final List<Sentence> choices;

  @override
  final Tr explanation;

  @override
  Category get category => Category.excludedMiddle;

  @override
  List<Tr> get premises => [statement.text];

  @override
  Tr get prompt => const Tr(
    'Какое утверждение означает, что это неверно?',
    'Which statement means that this is false?',
    'Hangi önerme bunun yanlış olduğunu söyler?',
  );

  @override
  List<TextOption> get options => [for (final c in choices) TextOption(c.text)];

  /// Варианты, которые истинны в точности там, где утверждение ложно.
  List<int> get negations {
    final rows = truthTable([statement, ...choices]);
    return [
      for (var i = 0; i < choices.length; i++)
        if (rows.every((r) => r[i + 1] == !r[0])) i,
    ];
  }

  @override
  int get answer => negations.isEmpty ? -1 : negations.first;

  @override
  List<String> verify() {
    final n = negations;
    return n.length == 1 ? [] : ['$id: ${n.length} options are the negation'];
  }
}

// ── Тождество: подмена понятия ─────────────────────────────────────────────

enum Flaw { none, equivocation, nonSequitur }

const flawOptions = [
  TextOption(
    Tr('Рассуждение верно', 'The reasoning is valid', 'Akıl yürütme geçerli'),
  ),
  TextOption(
    Tr(
      'Ошибка: слово меняет смысл',
      'Flaw: a word changes its meaning',
      'Hata: bir kelime anlam değiştiriyor',
    ),
  ),
  TextOption(
    Tr(
      'Ошибка: вывод не следует',
      'Flaw: the conclusion does not follow',
      'Hata: sonuç çıkmıyor',
    ),
  ),
];

/// Рассуждение, где одно слово может употребляться в двух смыслах.
///
/// Внутри у такого слова два понятия: [split] — номер второго смысла,
/// [merged] — номер первого. Если со склеенными смыслами вывод следует, а
/// с раздельными — нет, это подмена понятия (нарушение закона тождества).
class EquivocationQuestion extends Question {
  const EquivocationQuestion({
    required super.id,
    required super.difficulty,
    required this.lines,
    required this.model,
    required this.conclusion,
    required this.terms,
    required this.flaw,
    required this.explanation,
    this.split,
    this.merged,
  });

  /// Текст рассуждения: посылки и вывод «Значит, …».
  final List<Tr> lines;

  /// Посылки в виде категорических утверждений.
  final List<Stmt> model;
  final Stmt conclusion;

  /// Сколько понятий в модели.
  final int terms;
  final int? split;
  final int? merged;
  final Flaw flaw;

  @override
  final Tr explanation;

  @override
  Category get category => Category.identity;

  @override
  List<Tr> get premises => lines;

  @override
  Tr get prompt => const Tr(
    'Верно ли рассуждение?',
    'Is the reasoning valid?',
    'Akıl yürütme geçerli mi?',
  );

  @override
  List<TextOption> get options => flawOptions;

  @override
  int get answer => flaw.index;

  Flaw get computed {
    final actual = judgeStmts(model, conclusion, terms);
    if (actual == Verdict.yes) return Flaw.none;
    if (split != null && merged != null) {
      final apparent = judgeStmts(
        [for (final s in model) s.rename(split!, merged!)],
        conclusion.rename(split!, merged!),
        terms,
      );
      if (apparent == Verdict.yes) return Flaw.equivocation;
    }
    return Flaw.nonSequitur;
  }

  @override
  List<String> verify() {
    final errors = <String>[];
    if (judgeStmts(model, conclusion, terms) == null) {
      errors.add('$id: premises contradict each other');
    }
    final c = computed;
    if (c != flaw) errors.add('$id: expected $flaw, logic gives $c');
    if (flaw == Flaw.equivocation && (split == null || merged == null)) {
      errors.add('$id: an equivocation needs split and merged terms');
    }
    return errors;
  }
}

// ── Что обязательно следует: три варианта, верен один ──────────────────────

/// Условие и три вывода; обязательно следует ровно один.
///
/// [background] — то, что понятно из слов, но не сказано отдельно (например,
/// «треснутая» значит «не целая»). Эти посылки участвуют в проверке, но не
/// показываются.
class FollowsQuestion extends Question {
  const FollowsQuestion({
    required super.id,
    required super.difficulty,
    required this.given,
    required this.choices,
    required this.explanation,
    this.background = const [],
  });

  final List<Sentence> given;
  final List<Sentence> background;
  final List<Sentence> choices;

  @override
  final Tr explanation;

  @override
  Category get category => Category.follows;

  @override
  List<Tr> get premises => [for (final s in given) s.text];

  @override
  Tr get prompt => const Tr(
    'Что из этого обязательно следует?',
    'Which of these necessarily follows?',
    'Bunlardan hangisi kesinlikle çıkar?',
  );

  @override
  List<TextOption> get options => [for (final c in choices) TextOption(c.text)];

  /// Варианты, которые следуют из условия.
  List<int> get following => [
    for (var i = 0; i < choices.length; i++)
      if (judge([...given, ...background], choices[i]) == Verdict.yes) i,
  ];

  @override
  int get answer => following.isEmpty ? -1 : following.first;

  @override
  List<String> verify() {
    if (judge([...given, ...background], given.first) == null) {
      return ['$id: premises contradict each other'];
    }
    final f = following;
    return f.length == 1
        ? []
        : ['$id: ${f.length} options follow (${f.join(', ')})'];
  }
}

// ── Правила силлогизма (силлогистика Аристотеля) ───────────────────────────

/// Распределён ли термин в суждении: говорит ли оно обо всём его объёме.
/// A «все S — P»: распределён S; E «ни один S не P»: оба; I «некоторые S —
/// P»: ни один; O «некоторые S — не P»: распределён P.
bool distributed(Stmt s, int term) => switch (s.q) {
  Quant.all => term == s.x,
  Quant.no => term == s.x || term == s.y,
  Quant.some => false,
  Quant.someNot => term == s.y,
};

bool _negative(Stmt s) => s.q == Quant.no || s.q == Quant.someNot;
bool _particular(Stmt s) => s.q == Quant.some || s.q == Quant.someNot;

/// Какие из семи правил простого категорического силлогизма нарушены.
///
/// 1 — три термина; 2 — средний распределён хотя бы раз; 3 — не
/// распределённый в посылке не распределён в выводе; 4 — из двух
/// отрицательных посылок вывода нет; 5 — вывод отрицательный тогда и только
/// тогда, когда одна посылка отрицательная; 6 — из двух частных посылок вывода нет; 7 — при частной
/// посылке вывод частный.
Set<int> brokenRules(Stmt major, Stmt minor, Stmt conclusion) {
  final out = <int>{};
  final terms = {
    major.x,
    major.y,
    minor.x,
    minor.y,
    conclusion.x,
    conclusion.y,
  };
  if (terms.length != 3) return {1};
  final s = conclusion.x, p = conclusion.y;
  final m = terms.difference({s, p}).single;
  if (!distributed(major, m) && !distributed(minor, m)) out.add(2);
  for (final t in [s, p]) {
    final premise = [major, minor].firstWhere((x) => x.x == t || x.y == t);
    if (distributed(conclusion, t) && !distributed(premise, t)) out.add(3);
  }
  final neg = [major, minor].where(_negative).length;
  if (neg == 2) out.add(4);
  if (neg == 1 && !_negative(conclusion)) out.add(5);
  if (neg == 0 && _negative(conclusion)) out.add(5);
  final part = [major, minor].where(_particular).length;
  if (part == 2) out.add(6);
  if (part == 1 && !_particular(conclusion)) out.add(7);
  return out;
}

/// Варианты «какое правило нарушено» — простыми словами, без «терминов»
/// и «посылок»: так их понимает и тот, кто учебник не открывал. Номер
/// правила в скобках ведёт к учебнику.
const ruleOptions = <int, Tr>{
  0: Tr(
    'Всё по правилам — вывод верен',
    'Everything follows the rules — the conclusion is valid',
    'Her şey kurallara uygun — sonuç geçerli',
  ),
  1: Tr(
    'Одно слово в двух смыслах — понятий уже не три (правило 1)',
    'One word in two meanings — no longer three ideas (rule 1)',
    'Bir kelime iki anlamda — artık üç kavram yok (1. kural)',
  ),
  2: Tr(
    'Общее слово первых двух фраз нигде не значит «все» — связи нет (правило 2)',
    'The word the first two lines share never means “all” — no link (rule 2)',
    'İlk iki cümlenin ortak kelimesi hiçbir yerde “hepsi” demek değil — bağ yok (2. kural)',
  ),
  3: Tr(
    'В выводе слово значит «все», а в первых фразах — лишь часть (правило 3)',
    'A word means “all” in the conclusion but only “some” above (rule 3)',
    'Bir kelime sonuçta “hepsi” demek, yukarıdaki cümlelerde ise yalnızca “bir kısmı” (3. kural)',
  ),
  4: Tr(
    'Обе первые фразы с «не» — из двух «нет» вывода не будет (правило 4)',
    'Both first lines are negative (“no”, “not”) — two “no”s lead nowhere (rule 4)',
    'İlk iki cümle de olumsuz — iki “hayır”dan sonuç çıkmaz (4. kural)',
  ),
  5: Tr(
    'Одна из первых фраз с «не», а вывод без «не» — или наоборот (правило 5)',
    'One first line is negative but the conclusion isn’t — or the other way round (rule 5)',
    'İlk cümlelerden biri olumsuz ama sonuç olumlu — ya da tersi (5. kural)',
  ),
  6: Tr(
    'Обе первые фразы — только про «некоторых»: вывода нет (правило 6)',
    'Both first lines speak only of “some” — nothing follows (rule 6)',
    'İlk iki cümle de yalnızca “bazıları”ndan söz ediyor — sonuç çıkmaz (6. kural)',
  ),
  7: Tr(
    'Одна из первых фраз — про «некоторых», а вывод — про «всех» (правило 7)',
    'A first line speaks of “some”, but the conclusion of “all” (rule 7)',
    'İlk cümlelerden biri “bazıları” diyor ama sonuç “hepsi” diyor (7. kural)',
  ),
};

/// Силлогизм и вопрос «какое правило нарушено» (0 — все соблюдены).
class SyllogismRuleQuestion extends Question {
  const SyllogismRuleQuestion({
    required super.id,
    required super.difficulty,
    required this.lines,
    required this.major,
    required this.minor,
    required this.conclusion,
    required this.terms,
    required this.choices,
    required this.explanation,
  });

  final List<Tr> lines;
  final Stmt major, minor, conclusion;

  /// Сколько понятий в модели (4 — если одно слово в двух смыслах).
  final int terms;

  /// Номера правил в вариантах; 0 — «все правила соблюдены».
  final List<int> choices;

  @override
  final Tr explanation;

  @override
  Category get category => Category.syllogism;

  @override
  List<Tr> get premises => lines;

  @override
  Tr get prompt => const Tr(
    'Верен ли вывод? Если нет — что не так?',
    'Is the conclusion valid? If not, what is wrong?',
    'Sonuç geçerli mi? Değilse sorun ne?',
  );

  @override
  List<TextOption> get options => [
    for (final c in choices) TextOption(ruleOptions[c]!),
  ];

  Set<int> get broken => brokenRules(major, minor, conclusion);

  /// Варианты, которые верны: нарушенное правило или «все соблюдены».
  List<int> get correct {
    final b = broken;
    return [
      for (var i = 0; i < choices.length; i++)
        if (choices[i] == 0 ? b.isEmpty : b.contains(choices[i])) i,
    ];
  }

  @override
  int get answer => correct.isEmpty ? -1 : correct.first;

  @override
  List<String> verify() {
    final errors = <String>[];
    final c = correct;
    if (c.length != 1) {
      errors.add('$id: ${c.length} options are right (broken: $broken)');
    }
    // Правила и перебор моделей должны соглашаться: правила соблюдены
    // ровно тогда, когда вывод действительно следует.
    final valid = judgeStmts([major, minor], conclusion, terms) == Verdict.yes;
    if (valid != broken.isEmpty) {
      errors.add(
        '$id: rules say ${broken.isEmpty ? 'valid' : 'invalid'}, models say ${valid ? 'valid' : 'invalid'}',
      );
    }
    if (choices.toSet().length != choices.length) {
      errors.add('$id: repeated options');
    }
    return errors;
  }
}

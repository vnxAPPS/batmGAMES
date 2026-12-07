import 'package:flutter_test/flutter_test.dart';
import 'package:vnxlogic/logic/bank.dart';
import 'package:vnxlogic/logic/lessons.dart';
import 'package:vnxlogic/logic/questions.dart';

void main() {
  test('every question is sound: the answer is computed by logic', () {
    final errors = [for (final q in bank) ...q.verify()];
    expect(errors, isEmpty, reason: errors.join('\n'));
  });

  test('ids are unique', () {
    final ids = bank.map((q) => q.id).toList();
    expect(ids.toSet().length, ids.length);
  });

  test(
    'every active rubric has a lesson and easy, medium and hard questions',
    () {
      for (final c in activeCategories) {
        expect(lessons[c], isNotNull, reason: '$c');
        final d = byCategory(c).map((q) => q.difficulty).toSet();
        expect(d, containsAll([1, 2, 3]), reason: '$c has difficulties $d');
      }
    },
  );

  test('only logic: the four laws, what follows, knights; the author rubric hidden while empty', () {
    expect(activeCategories, [
      Category.identity,
      Category.contradiction,
      Category.excludedMiddle,
      Category.sufficientReason,
      Category.follows,
      Category.knights,
    ]);
  });

  test('answers are not always in the same place', () {
    for (final c in activeCategories) {
      final slots = byCategory(c).map((q) => q.answer).toSet();
      expect(
        slots.length,
        greaterThanOrEqualTo(2),
        reason: '$c answers: $slots',
      );
    }
  });

  test('texts are filled in both languages', () {
    for (final q in bank) {
      for (final t in [
        q.prompt,
        q.explanation,
        ...q.premises,
        for (final o in q.options) o.text,
      ]) {
        expect(t.ru.trim(), isNotEmpty, reason: q.id);
        expect(t.en.trim(), isNotEmpty, reason: q.id);
      }
    }
    for (final l in lessons.values) {
      for (final t in [l.title, l.law, ...l.body]) {
        expect(t.ru.trim(), isNotEmpty);
        expect(t.en.trim(), isNotEmpty);
      }
    }
  });

  group('logic engines', () {
    test('propositional: valid and invalid forms', () {
      const a = PropSentence(V('a'), Tr('a', 'a'));
      const b = PropSentence(V('b'), Tr('b', 'b'));
      const ab = PropSentence(Imp(V('a'), V('b')), Tr('a→b', 'a→b'));
      const notA = PropSentence(Not(V('a')), Tr('¬a', '¬a'));
      const notB = PropSentence(Not(V('b')), Tr('¬b', '¬b'));
      expect(judge([ab, a], b), Verdict.yes, reason: 'modus ponens');
      expect(judge([ab, notB], notA), Verdict.yes, reason: 'modus tollens');
      expect(
        judge([ab, b], a),
        Verdict.cannotTell,
        reason: 'affirming the consequent',
      );
      expect(
        judge([ab, notA], notB),
        Verdict.cannotTell,
        reason: 'denying the antecedent',
      );
      expect(judge([a, notA], b), isNull, reason: 'contradictory premises');
    });

    test('categorical: the square of opposition', () {
      const t = [Term('с', 'с', 's', 's'), Term('п', 'п', 'p', 'p')];
      CatSentence s(Quant q) => CatSentence(Stmt(q, 0, 1), t);
      bool canBoth(Quant x, Quant y, {required bool truth}) =>
          truthTable([s(x), s(y)]).any((r) => r[0] == truth && r[1] == truth);
      // Противоречащие: не оба истинны и не оба ложны.
      expect(canBoth(Quant.all, Quant.someNot, truth: true), isFalse);
      expect(canBoth(Quant.all, Quant.someNot, truth: false), isFalse);
      expect(canBoth(Quant.no, Quant.some, truth: false), isFalse);
      // Противные: не оба истинны, но оба ложны — могут.
      expect(canBoth(Quant.all, Quant.no, truth: true), isFalse);
      expect(canBoth(Quant.all, Quant.no, truth: false), isTrue);
      // Подпротивные: оба истинны — могут, оба ложны — нет.
      expect(canBoth(Quant.some, Quant.someNot, truth: true), isTrue);
      expect(canBoth(Quant.some, Quant.someNot, truth: false), isFalse);
    });

    test('a four-term syllogism is invalid', () {
      // Все M1 — P; все S — M2; значит, все S — P: нет, если M1 ≠ M2.
      final premises = [
        const Stmt(Quant.all, 1, 3),
        const Stmt(Quant.all, 0, 2),
      ];
      expect(
        judgeStmts(premises, const Stmt(Quant.all, 0, 3), 4),
        Verdict.cannotTell,
      );
      expect(
        judgeStmts(
          [for (final p in premises) p.rename(2, 1)],
          const Stmt(Quant.all, 0, 3),
          4,
        ),
        Verdict.yes,
      );
    });
  });

  group('verify catches broken questions', () {
    const t = [
      Term('а', 'а', 'a', 'a'),
      Term('б', 'б', 'b', 'b'),
      Term('в', 'в', 'c', 'c'),
    ];

    test('wrong inference verdict', () {
      const q = InferenceQuestion(
        id: 'bad',
        difficulty: 1,
        given: [CatSentence(Stmt(Quant.all, 0, 1), t)],
        conclusion: CatSentence(Stmt(Quant.all, 1, 0), t),
        verdict: Verdict.yes,
        explanation: Tr('-', '-'),
      );
      expect(q.verify(), isNotEmpty);
    });

    test('a pair called compatible when it is not', () {
      const q = PairQuestion(
        id: 'bad',
        difficulty: 1,
        bothFalse: false,
        possible: true,
        a: PropSentence(V('x'), Tr('x', 'x')),
        b: PropSentence(Not(V('x')), Tr('¬x', '¬x')),
        explanation: Tr('-', '-'),
      );
      expect(q.verify(), isNotEmpty);
    });

    test('negation with two equivalent right answers', () {
      const q = NegationQuestion(
        id: 'bad',
        difficulty: 1,
        statement: CatSentence(Stmt(Quant.some, 0, 1), t),
        choices: [
          CatSentence(Stmt(Quant.no, 0, 1), t),
          CatSentence(Stmt(Quant.no, 1, 0), t),
        ],
        explanation: Tr('-', '-'),
      );
      expect(q.verify().single, contains('2 options'));
    });

    test('an equivocation that is really valid', () {
      const q = EquivocationQuestion(
        id: 'bad',
        difficulty: 1,
        terms: 4,
        split: 2,
        merged: 1,
        lines: [Tr('-', '-')],
        model: [Stmt(Quant.all, 0, 1), Stmt(Quant.all, 1, 3)],
        conclusion: Stmt(Quant.all, 0, 3),
        flaw: Flaw.equivocation,
        explanation: Tr('-', '-'),
      );
      expect(q.verify().join(), contains('logic gives Flaw.none'));
    });

    test('knights puzzle with two solutions', () {
      const q = KnightsQuestion(
        id: 'bad',
        difficulty: 1,
        people: [Tr('А', 'A'), Tr('Б', 'B')],
        claims: [Claim(0, Knight(0), Tr('-', '-'))],
        choices: [
          (Tr('-', '-'), [true, true]),
          (Tr('-', '-'), [false, false]),
        ],
        answer: 0,
        explanation: Tr('-', '-'),
      );
      expect(q.verify().single, contains('consistent assignments'));
    });
  });

  test('what follows: exactly one of three options follows', () {
    final fw = byCategory(Category.follows);
    expect(fw.length, 30);
    for (final q in fw) {
      expect(q.options.length, 3, reason: q.id);
    }
  });

  test('verify catches a follows question with two right options', () {
    const q = FollowsQuestion(
      id: 'bad',
      difficulty: 1,
      given: [PropSentence(And(V('a'), V('b')), Tr('-', '-'))],
      choices: [
        PropSentence(V('a'), Tr('a', 'a')),
        PropSentence(V('b'), Tr('b', 'b')),
        PropSentence(V('c'), Tr('c', 'c')),
      ],
      explanation: Tr('-', '-'),
    );
    expect(q.verify().single, contains('2 options follow'));
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:vnxlogic/logic/bank.dart';
import 'package:vnxlogic/logic/figures.dart';
import 'package:vnxlogic/logic/questions.dart';

void main() {
  test(
    'every question is sound: the rule gives the answer, options differ',
    () {
      final errors = [for (final q in bank) ...q.verify()];
      expect(errors, isEmpty, reason: errors.join('\n'));
    },
  );

  test('ids are unique', () {
    final ids = bank.map((q) => q.id).toList();
    expect(ids.toSet().length, ids.length);
  });

  test('each category has easy, medium and hard questions', () {
    for (final c in Category.values) {
      final d = byCategory(c).map((q) => q.difficulty).toSet();
      expect(d, containsAll([1, 2, 3]), reason: '$c has difficulties $d');
    }
  });

  test('answers are spread over the option slots', () {
    final slots = <int, int>{};
    for (final q in bank.where(
      (q) => q.options.length == 4 && q is! SyllogismQuestion,
    )) {
      slots[q.answer] = (slots[q.answer] ?? 0) + 1;
    }
    expect(slots.length, greaterThanOrEqualTo(3), reason: '$slots');
  });

  test('texts are filled in both languages', () {
    for (final q in bank) {
      for (final t in [q.prompt, q.explanation]) {
        expect(t.ru.trim(), isNotEmpty, reason: q.id);
        expect(t.en.trim(), isNotEmpty, reason: q.id);
        expect(t.ru, isNot(contains('…')), reason: '${q.id}: ${t.ru}');
      }
    }
  });

  group('logic engines', () {
    test('syllogisms: classic valid and invalid forms', () {
      const all01 = Stmt(Quant.all, 0, 1), all12 = Stmt(Quant.all, 1, 2);
      expect(judge([all01, all12], const Stmt(Quant.all, 0, 2)), Verdict.yes);
      expect(judge([all01], const Stmt(Quant.all, 1, 0)), Verdict.cannotTell);
      expect(
        judge([const Stmt(Quant.no, 0, 1)], const Stmt(Quant.some, 0, 1)),
        Verdict.no,
      );
      expect(
        judge([all01, const Stmt(Quant.no, 0, 1)], all01),
        isNull,
        reason: 'contradiction',
      );
    });

    test('ciphers wrap around the alphabet', () {
      expect(const Cipher(shift: 1).apply('ЯЗЬ', ruAlphabet), 'АИЭ');
      expect(const Cipher(shift: -1).apply('MAP', enAlphabet), 'LZO');
      expect(
        const Cipher(shift: 1, byPosition: true).apply('CAT', enAlphabet),
        'DCW',
      );
      expect(const Cipher(reverse: true).apply('STAR', enAlphabet), 'RATS');
    });
  });

  group('verify catches broken questions', () {
    const t = [
      Term('а', 'а', 'a', 'a'),
      Term('б', 'б', 'b', 'b'),
      Term('в', 'в', 'c', 'c'),
    ];
    test('wrong syllogism verdict', () {
      const q = SyllogismQuestion(
        id: 'bad',
        difficulty: 1,
        terms: t,
        premises: [Stmt(Quant.all, 0, 1)],
        conclusion: Stmt(Quant.all, 1, 0),
        verdict: Verdict.yes,
        explanation: Tr('-', '-'),
      );
      expect(q.verify(), isNotEmpty);
    });

    test('knights puzzle with two solutions', () {
      const q = KnightsQuestion(
        id: 'bad',
        difficulty: 1,
        people: [Tr('А', 'A'), Tr('Б', 'B')],
        claims: [Claim(0, Honest(0), Tr('-', '-'))],
        choices: [
          (Tr('-', '-'), [true, true]),
          (Tr('-', '-'), [false, false]),
        ],
        answer: 0,
        explanation: Tr('-', '-'),
      );
      expect(q.verify().single, contains('consistent assignments'));
    });

    test('order puzzle whose answer is not forced', () {
      const q = OrderQuestion(
        id: 'bad',
        difficulty: 1,
        people: [Tr('А', 'A'), Tr('Б', 'B'), Tr('В', 'C')],
        facts: [Before(0, 1)],
        story: Tr('-', '-'),
        ask: Tr('-', '-'),
        place: 0,
        choices: [0, 1, 2, -1],
        answer: 0,
        explanation: Tr('-', '-'),
      );
      expect(q.verify(), isNotEmpty);
    });

    test('odd one out with two possible answers', () {
      const q = OddNumberQuestion(
        id: 'bad',
        difficulty: 1,
        items: [3, 7, 9, 11, 14],
        odd: 2,
        trait: 'prime',
        explanation: Tr('-', '-'),
      );
      expect(q.verify().join(), contains('even'));
    });

    test('matrix cells that no simple rule explains', () {
      // A checkerboard is not one of the rules a player is expected to see.
      final p = predictions<String>(
        (r, c) => (r == 2 && c == 2) ? null : ((r + c).isEven ? 'A' : 'B'),
      );
      expect(p, isEmpty);
      // A clean "by column" grid predicts exactly one value.
      expect(predictions<int>((r, c) => (r == 2 && c == 2) ? null : c + 1), {
        3,
      });
    });

    test('sequence that runs out of room', () {
      const q = SequenceQuestion(
        id: 'bad',
        difficulty: 1,
        start: Figure(Shape.circle, count: 3),
        dCount: 1,
      );
      expect(q.verify().join(), contains('figures'));
    });
  });
}

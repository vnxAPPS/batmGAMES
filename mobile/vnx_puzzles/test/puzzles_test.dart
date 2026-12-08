import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vnx_puzzles/vnx_puzzles.dart';

void main() {
  test('every puzzle is sound: the rule gives the answer, options differ', () {
    final errors = [for (final q in bank) ...q.verify()];
    expect(errors, isEmpty, reason: errors.join('\n'));
  });

  test('ids are unique and texts are in both languages', () {
    final ids = bank.map((q) => q.id).toList();
    expect(ids.toSet().length, ids.length);
    for (final q in bank) {
      for (final t in [q.prompt, q.explanation]) {
        expect(t.ru.trim(), isNotEmpty, reason: q.id);
        expect(t.en.trim(), isNotEmpty, reason: q.id);
      }
    }
  });

  test('each topic has easy, medium and hard puzzles', () {
    for (final c in Category.values) {
      final d = byCategory(c).map((q) => q.difficulty).toSet();
      expect(d, containsAll([1, 2, 3]), reason: '$c has $d');
    }
  });

  group('verify catches broken puzzles', () {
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
      final p = predictions<String>(
        (r, c) => (r == 2 && c == 2) ? null : ((r + c).isEven ? 'A' : 'B'),
      );
      expect(p, isEmpty);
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

    test('ciphers wrap around the alphabet', () {
      expect(const Cipher(shift: 1).apply('ЯЗЬ', ruAlphabet), 'АИЭ');
      expect(const Cipher(shift: -1).apply('MAP', enAlphabet), 'LZO');
      expect(
        const Cipher(shift: 1, byPosition: true).apply('CAT', enAlphabet),
        'DCW',
      );
    });
  });

  testWidgets('every figure draws', (tester) async {
    for (final shape in Shape.values) {
      for (final fill in Fill.values) {
        for (final count in [1, 2, 3, 4, 5]) {
          await tester.pumpWidget(
            Center(
              child: SizedBox.square(
                dimension: 80,
                child: FigureView(
                  Figure(shape, count: count, fill: fill, turn: count),
                ),
              ),
            ),
          );
          expect(tester.takeException(), isNull, reason: '$shape $fill $count');
        }
      }
    }
  });
}

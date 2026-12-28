import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnx_connect/deck.dart';
import 'package:vnxbiology/connect/party_screen.dart';
import 'package:vnxbiology/logic/questions.dart';
import 'package:vnxbiology/logic/session.dart';
import 'package:vnxbiology/results.dart';

void main() {
  test('FNV-1a matches the reference values', () {
    // Значения из спецификации FNV (draft-eastlake-fnv), 32 бита.
    expect(fnv1a(''), 0x811c9dc5);
    expect(fnv1a('a'), 0xe40c292c);
    expect(fnv1a('foobar'), 0xbf9cf968);
    // Как на телефоне в CI (сборка 497821): какао — четвёртый вариант.
    expect(bank.firstWhere((q) => q.id == 'fl-cacao').answer, 3);
  });

  group('bank', () {
    test('every question is valid in all three languages', () {
      final errors = [for (final q in bank) ...q.verify()];
      expect(errors, isEmpty);
    });

    test('"odd one out" always names what the other three are', () {
      // Без признака у четвёрки почти всегда два честных ответа: рядом с
      // амёбой и инфузорией муравей — многоклеточный, а бактерия —
      // единственный прокариот.
      final odd = [for (final q in bank) if (q.kind == Kind.odd) q];
      expect(odd, hasLength(15));
      for (final q in odd) {
        expect(q.group, isNotNull, reason: q.id);
        expect(q.prompt.ru, startsWith('Три из четырёх — ${q.group!.ru}.'));
        expect(q.prompt.en, startsWith('Three of the four are ${q.group!.en}.'));
        expect(q.prompt.tr, startsWith('Bunlardan üçü ${q.group!.tr}.'));
        for (final s in q.group!.all) {
          expect(s.trim(), isNotEmpty, reason: q.id);
        }
      }
      final ant = bank.firstWhere((q) => q.id == 'mi-unicellular-odd');
      expect(ant.prompt.ru, 'Три из четырёх — одноклеточные. Кто здесь лишний?');
      expect(ant.options[ant.answer].text.ru, 'Муравей');
    });

    test('ids are unique and say their rubric', () {
      final ids = {for (final q in bank) q.id};
      expect(ids.length, bank.length);
      const prefix = {
        Category.flora: 'fl-',
        Category.fauna: 'fa-',
        Category.human: 'hu-',
        Category.micro: 'mi-',
      };
      for (final q in bank) {
        expect(q.id, startsWith(prefix[q.category]!), reason: q.id);
      }
    });

    test('every rubric has enough questions of every difficulty', () {
      for (final c in Category.values) {
        final list = byCategory(c);
        expect(list.length, greaterThanOrEqualTo(20), reason: c.name);
        for (final d in [1, 2, 3]) {
          expect(
            list.where((q) => q.difficulty == d).length,
            greaterThanOrEqualTo(2),
            reason: '${c.name} d$d',
          );
        }
        expect(
          list.where((q) => q.kind == Kind.fact).length,
          greaterThanOrEqualTo(5),
          reason: '${c.name} facts',
        );
      }
      expect(facts.length, greaterThanOrEqualTo(quizLength * 2));
    });

    test('facts and myths are both there', () {
      expect(facts.where((q) => q.truth!).length, greaterThanOrEqualTo(6));
      expect(facts.where((q) => !q.truth!).length, greaterThanOrEqualTo(6));
    });

    test('the right answer is not always in the same place', () {
      final counts = List.filled(4, 0);
      final choices = bank.where((q) => q.options.length == 4).toList();
      for (final q in choices) {
        counts[q.answer]++;
      }
      for (final c in counts) {
        expect(
          c / choices.length,
          inInclusiveRange(0.12, 0.40),
          reason: '$counts',
        );
      }
      final pairs = bank.where((q) => q.kind == Kind.compare).toList();
      expect(pairs.map((q) => q.answer).toSet().length, 2, reason: 'compare');
    });

    test('the right option is the authored one', () {
      for (final q in bank.where((q) => q.kind != Kind.fact)) {
        expect(q.options[q.answer].text, same(q.right), reason: q.id);
      }
      for (final q in facts) {
        expect(q.answer, q.truth! ? 0 : 1, reason: q.id);
      }
    });

    test('no text keeps stray spaces or a doubled word gap', () {
      for (final q in bank) {
        for (final t in q.texts) {
          for (final s in t.all) {
            expect(s, isNot(contains('  ')), reason: q.id);
            expect(s.trim(), s, reason: q.id);
          }
        }
      }
    });
  });

  group('modes', () {
    test('a quiz has 10 questions of its mode, easy first', () {
      for (final m in Mode.values) {
        for (var seed = 0; seed < 20; seed++) {
          final s = TestSession.random(m, Random(seed));
          expect(s.questions.length, quizLength, reason: m.name);
          expect(s.questions.toSet().length, quizLength, reason: 'no repeats');
          for (final q in s.questions) {
            if (m.category != null) expect(q.category, m.category);
            if (m == Mode.myths) expect(q.kind, Kind.fact);
          }
          final d = [for (final q in s.questions) q.difficulty];
          expect(d, [...d]..sort(), reason: 'difficulty grows');
        }
      }
    });

    test('mixed takes every rubric', () {
      for (var seed = 0; seed < 20; seed++) {
        final s = TestSession.random(Mode.mixed, Random(seed));
        final cats = {for (final q in s.questions) q.category};
        expect(cats, Category.values.toSet());
      }
    });

    test('a rubric quiz mixes difficulties', () {
      final s = TestSession.random(Mode.fauna, Random(1));
      expect({for (final q in s.questions) q.difficulty}, {1, 2, 3});
    });

    test('score is 0–100 by difficulty points', () {
      final s = TestSession.random(Mode.mixed, Random(2));
      expect(s.score, 0);
      for (var i = 0; i < s.questions.length; i++) {
        s.answers[i] = s.questions[i].answer;
      }
      expect(s.score, 100);
      expect(s.correctCount, quizLength);
    });

    test('levels', () {
      expect(levelFor(100).en, 'Nature expert');
      expect(levelFor(80).en, 'Naturalist');
      expect(levelFor(60).en, 'Explorer');
      expect(levelFor(40).en, 'Young biologist');
      expect(levelFor(0).en, 'Beginner');
    });
  });

  group('riddle of the day', () {
    test('numbers start on 1 December 2026 and change at local midnight', () {
      expect(Daily.dayNumber(DateTime(2026, 12, 1, 0, 1)), 1);
      expect(Daily.dayNumber(DateTime(2026, 12, 12, 23, 59)), 12);
      expect(Daily.dayNumber(DateTime(2026, 12, 13, 0, 0)), 13);
      expect(Daily.dayNumber(DateTime(2027, 1, 1)), 32);
    });

    test(
      'the same day gives the same question; a full round has no repeats',
      () {
        expect(Daily.questionFor(12), same(Daily.questionFor(12)));
        final round = {
          for (var d = 1; d <= bank.length; d++) Daily.questionFor(d),
        };
        expect(round.length, bank.length);
        expect(Daily.questionFor(bank.length + 1), same(Daily.questionFor(1)));
      },
    );

    test('a streak grows on right answers day after day and resets', () async {
      SharedPreferences.setMockInitialValues({});
      final r = Results(await SharedPreferences.getInstance());
      expect(r.streakOn(10), 0);
      await r.recordDaily(10, right: true);
      expect(r.dailyDone(10), isTrue);
      expect(r.streakOn(10), 1);
      await r.recordDaily(10, right: false);
      expect(r.dailyRight, isTrue, reason: 'only the first answer counts');
      await r.recordDaily(11, right: true);
      expect(r.streakOn(11), 2);
      expect(r.streakOn(12), 2, reason: 'still alive the next morning');
      expect(r.streakOn(13), 0, reason: 'a missed day breaks it');
      await r.recordDaily(13, right: true);
      expect(r.streakOn(13), 1);
      await r.recordDaily(14, right: false);
      expect(r.streakOn(14), 0);
    });
  });

  test('records are kept per mode', () async {
    SharedPreferences.setMockInitialValues({'best-flora': 40});
    final prefs = await SharedPreferences.getInstance();
    final r = Results(prefs);
    expect(r.best(Mode.flora), 40);
    expect(await r.recordTest(Mode.flora, 30), isFalse);
    expect(await r.recordTest(Mode.flora, 70), isTrue);
    expect(await r.recordTest(Mode.myths, 10), isTrue);
    expect(r.best(Mode.flora), 70);
    expect(r.bestOverall, 70);
    expect(prefs.getInt('best-myths'), 10);
    expect(await r.merge({'fauna': 90, 'flora': 50, 'unknown': 5}), isTrue);
    expect(r.best(Mode.fauna), 90);
    expect(r.best(Mode.flora), 70);
  });

  test('vnxAIRconnect games and quizzes in a row take fresh questions first', () {
    var seen = <String>[];
    final shown = <String>{};
    final games = bank.length ~/ partyRounds;
    for (var game = 0; game < games; game++) {
      final qs = partyQuestions(seen, Random(game));
      expect(qs, hasLength(partyRounds));
      expect(
        qs.where((q) => shown.contains(q.id)),
        isEmpty,
        reason: 'game $game',
      );
      shown.addAll(qs.map((q) => q.id));
      seen = rememberSeen(seen, qs.map((q) => q.id));
    }
    // Каждый режим: столько викторин подряд без повторов, сколько вмещает
    // его банк.
    for (final m in Mode.values) {
      var seen = <String>[];
      final asked = <String>{};
      for (var run = 0; run < m.pool.length ~/ quizLength; run++) {
        final s = TestSession.random(m, Random(run), seen);
        expect(
          s.questions.where((q) => asked.contains(q.id)),
          isEmpty,
          reason: '${m.name} run $run',
        );
        asked.addAll(s.questions.map((q) => q.id));
        seen = rememberSeen(seen, s.questions.map((q) => q.id));
      }
    }
  });
}

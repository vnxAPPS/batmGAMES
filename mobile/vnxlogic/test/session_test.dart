import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnx_connect/deck.dart';
import 'package:vnxlogic/connect/party_screen.dart';
import 'package:vnxlogic/host/host.dart';
import 'package:vnxlogic/logic/bank.dart';
import 'package:vnxlogic/logic/questions.dart';
import 'package:vnxlogic/logic/session.dart';
import 'package:vnxlogic/results.dart';

Future<Results> _results([Map<String, Object> initial = const {}]) async {
  SharedPreferences.setMockInitialValues(initial);
  return Results(await SharedPreferences.getInstance());
}

void main() {
  group('test session', () {
    test('follows the plan: 20 questions, no repeats, easy to hard', () {
      for (var seed = 0; seed < 200; seed++) {
        final s = TestSession.random(Random(seed));
        expect(s.questions.length, testLength);
        expect(s.questions.map((q) => q.id).toSet().length, testLength);
        testPlan.forEach((c, n) {
          expect(
            s.questions.where((q) => q.category == c).length,
            n,
            reason: 'seed $seed, $c',
          );
        });
        final d = s.questions.map((q) => q.difficulty).toList();
        for (var i = 1; i < d.length; i++) {
          expect(d[i], greaterThanOrEqualTo(d[i - 1]), reason: 'seed $seed');
        }
        // В каждой теме есть и лёгкий, и трудный вопрос.
        for (final c in testPlan.keys) {
          final ds = s.questions
              .where((q) => q.category == c)
              .map((q) => q.difficulty)
              .toSet();
          expect(ds, containsAll([1, 2]), reason: 'seed $seed, $c');
        }
      }
    });

    test('different runs give different tests', () {
      final a = TestSession.random(Random(1)).questions.map((q) => q.id).join();
      final b = TestSession.random(Random(2)).questions.map((q) => q.id).join();
      expect(a, isNot(b));
    });

    test('score weighs hard questions more and tops out at 100', () {
      final s = TestSession.random(Random(3));
      for (var i = 0; i < s.questions.length; i++) {
        s.answers[i] = s.questions[i].answer;
      }
      expect(s.score, 100);
      expect(s.correctCount, testLength);
      // Только трудные верно — больше, чем только лёгкие.
      final hard = TestSession(s.questions);
      final easy = TestSession(s.questions);
      for (var i = 0; i < s.questions.length; i++) {
        if (s.questions[i].difficulty == 3) {
          hard.answers[i] = s.questions[i].answer;
        }
        if (s.questions[i].difficulty == 1) {
          easy.answers[i] = s.questions[i].answer;
        }
      }
      final hardCount = hard.correctCount, easyCount = easy.correctCount;
      if (hardCount == easyCount) expect(hard.score, greaterThan(easy.score));
    });

    test('levels go up with the score and never say IQ', () {
      final names = [
        for (final s in [0, 34, 35, 54, 55, 74, 75, 89, 90, 100])
          levelFor(s).en,
      ];
      expect(names, [
        'Beginner',
        'Beginner',
        'Apprentice',
        'Apprentice',
        'Analyst',
        'Analyst',
        'Strategist',
        'Strategist',
        'Logic master',
        'Logic master',
      ]);
      for (final s in [0, 50, 100]) {
        expect(levelFor(s).ru.toLowerCase(), isNot(contains('iq')));
      }
    });
  });

  group('results', () {
    test('keep the best score and the last ten', () async {
      final r = await _results();
      expect(await r.recordTest(40), isTrue);
      expect(await r.recordTest(30), isFalse);
      expect(await r.recordTest(70), isTrue);
      for (var i = 0; i < 10; i++) {
        await r.recordTest(i);
      }
      expect(r.best, 70);
      expect(r.testsTaken, 13);
      expect(r.history, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]);
      final again = Results(await SharedPreferences.getInstance());
      expect(again.best, 70);
      expect(again.history.length, 10);
    });

    test('merge takes the better best and unites practice', () async {
      final r = await _results({
        'best': 50,
        'trained': ['a'],
      });
      var notified = 0;
      r.addListener(() => notified++);
      expect(await r.merge(best: 40, trained: ['a']), isFalse);
      expect(notified, 0);
      expect(await r.merge(best: 80, trained: ['b']), isTrue);
      expect(r.best, 80);
      expect(r.trainedIds, {'a', 'b'});
    });
  });

  test('outside batmGAMES the host is a plain app', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final r = await _results();
    expect(Host.instance.embedded, isFalse);
    await Host.instance.attach(r);
    for (final h in Haptic.values) {
      Host.instance.haptic(h);
    }
    expect(Category.values.length, 8);
  });

  test('consecutive games take fresh questions first', () {
    var seen = <String>[];
    final shown = <String>{};
    var repeats = 0;
    for (var game = 0; game < 5; game++) {
      final qs = partyQuestions(seen, Random(game));
      expect(qs, hasLength(partyRounds));
      repeats += qs.where((q) => shown.contains(q.id)).length;
      shown.addAll(qs.map((q) => q.id));
      seen = rememberSeen(seen, qs.map((q) => q.id));
    }
    expect(repeats, 0, reason: 'five vnxAIRconnect games in a row');
    // Тесты по 20 вопросов подряд — тоже без повторов, пока хватает банка.
    seen = [];
    final asked = <String>{};
    final runs = bank.length ~/ testLength;
    expect(runs, greaterThanOrEqualTo(4));
    for (var run = 0; run < runs; run++) {
      final qs = TestSession.random(Random(run), seen).questions;
      expect(qs, hasLength(testLength));
      expect(
        qs.where((q) => asked.contains(q.id)),
        isEmpty,
        reason: 'run $run',
      );
      asked.addAll(qs.map((q) => q.id));
      seen = rememberSeen(seen, qs.map((q) => q.id));
    }
  });
}

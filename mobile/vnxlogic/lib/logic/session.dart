import 'dart:math';

import 'package:vnx_connect/deck.dart';

import 'bank.dart';
import 'questions.dart';

/// Сколько вопросов каждой рубрики в тесте: всего 20.
const testPlan = {
  Category.identity: 3,
  Category.contradiction: 3,
  Category.excludedMiddle: 3,
  Category.sufficientReason: 3,
  Category.follows: 3,
  Category.syllogism: 2,
  Category.knights: 3,
};

const testLength = 20;
const testTime = Duration(minutes: 20);

/// Очки за верный ответ по сложности.
int pointsFor(Question q) => const [0, 3, 5, 7][q.difficulty];

/// Один проход теста: какие вопросы, что ответил, сколько времени ушло.
class TestSession {
  TestSession(this.questions)
    : answers = List<int?>.filled(questions.length, null);

  /// Тест из банка: по плану тем, внутри темы — разной сложности, по
  /// возрастанию сложности от начала к концу.
  ///
  /// [seen] — история показанных вопросов (от давних к свежим): берутся
  /// только невиденные. Если в теме они кончились, место отдаётся
  /// невиденным вопросам других тем, и лишь когда кончатся все — самым
  /// давним. Так тесты и игры подряд не повторяются, пока хватает банка.
  factory TestSession.random([Random? rng, List<String> seen = const []]) {
    final r = rng ?? Random();
    final old = seen.toSet();
    bool isFresh(Question q) => !old.contains(q.id);
    final pools = {
      for (final c in testPlan.keys)
        c: freshFirst(byCategory(c), seen, (q) => q.id, r),
    };
    final picked = <Question>[];
    var missing = 0;
    testPlan.forEach((category, n) {
      final fresh = pools[category]!.where(isFresh).toList();
      final chosen = <Question>[];
      // Сначала по одному вопросу каждой сложности, потом что осталось.
      for (final d in [1, 2, 3]) {
        final q = fresh.where((q) => q.difficulty == d).firstOrNull;
        if (q != null && chosen.length < n) chosen.add(q);
      }
      for (final q in fresh) {
        if (chosen.length >= n) break;
        if (!chosen.contains(q)) chosen.add(q);
      }
      missing += n - chosen.length;
      picked.addAll(chosen);
    });
    // Невиденные других тем — из той темы, где их осталось больше всего.
    while (missing > 0) {
      List<Question> left(Category c) => [
        for (final q in pools[c]!)
          if (isFresh(q) && !picked.contains(q)) q,
      ];
      final best = testPlan.keys
          .map(left)
          .where((l) => l.isNotEmpty)
          .fold<List<Question>?>(
            null,
            (a, b) => a == null || b.length > a.length ? b : a,
          );
      if (best == null) break;
      picked.add(best.first);
      missing -= 1;
    }
    // Невиденных не осталось совсем — самые давние.
    if (missing > 0) {
      final oldest = freshFirst(
        [for (final c in testPlan.keys) ...byCategory(c)],
        seen,
        (q) => q.id,
        r,
      ).where((q) => !picked.contains(q));
      picked.addAll(oldest.take(missing));
    }
    picked.shuffle(r);
    // Устойчивая сортировка: сложность растёт, темы внутри уровня перемешаны.
    final ordered = [
      for (final d in [1, 2, 3]) ...picked.where((q) => q.difficulty == d),
    ];
    return TestSession(ordered);
  }

  final List<Question> questions;
  final List<int?> answers;
  Duration elapsed = Duration.zero;

  int get maxPoints => questions.fold(0, (s, q) => s + pointsFor(q));

  int get earned => [
    for (var i = 0; i < questions.length; i++)
      if (answers[i] == questions[i].answer) pointsFor(questions[i]),
  ].fold(0, (a, b) => a + b);

  int get correctCount => [
    for (var i = 0; i < questions.length; i++)
      answers[i] == questions[i].answer,
  ].where((x) => x).length;

  /// Баллы 0–100.
  int get score => maxPoints == 0 ? 0 : (earned * 100 / maxPoints).round();
}

/// Уровень по баллам. Не «IQ»: просто ступени для этого теста.
Tr levelFor(int score) {
  if (score >= 90) {
    return const Tr('Мастер логики', 'Logic master', 'Mantık ustası');
  }
  if (score >= 75) return const Tr('Стратег', 'Strategist', 'Stratejist');
  if (score >= 55) return const Tr('Аналитик', 'Analyst', 'Analist');
  if (score >= 35) return const Tr('Ученик', 'Apprentice', 'Çırak');
  return const Tr('Новичок', 'Beginner', 'Acemi');
}

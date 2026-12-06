import 'dart:math';

import 'bank.dart';
import 'questions.dart';

/// Сколько вопросов каждой рубрики в тесте: всего 20, по четыре на закон
/// и четыре задачи о рыцарях и лжецах.
const testPlan = {
  Category.identity: 4,
  Category.contradiction: 4,
  Category.excludedMiddle: 4,
  Category.sufficientReason: 4,
  Category.knights: 4,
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
  factory TestSession.random([Random? rng]) {
    final r = rng ?? Random();
    final picked = <Question>[];
    testPlan.forEach((category, n) {
      final pool = byCategory(category)..shuffle(r);
      final chosen = <Question>[];
      // Сначала по одному вопросу каждой сложности, потом что осталось.
      for (final d in [1, 2, 3]) {
        final q = pool
            .where((q) => q.difficulty == d && !chosen.contains(q))
            .firstOrNull;
        if (q != null && chosen.length < n) chosen.add(q);
      }
      for (final q in pool) {
        if (chosen.length >= n) break;
        if (!chosen.contains(q)) chosen.add(q);
      }
      picked.addAll(chosen);
    });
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
  if (score >= 90) return const Tr('Мастер логики', 'Logic master');
  if (score >= 75) return const Tr('Стратег', 'Strategist');
  if (score >= 55) return const Tr('Аналитик', 'Analyst');
  if (score >= 35) return const Tr('Ученик', 'Apprentice');
  return const Tr('Новичок', 'Beginner');
}

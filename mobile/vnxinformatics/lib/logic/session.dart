import 'dart:math';

import 'package:vnx_connect/deck.dart';

import 'questions.dart';

/// Режимы игры: рубрики, всё вперемешку и «правда или миф».
enum Mode {
  mixed,
  computer,
  internet,
  phone,
  keys,
  myths;

  Category? get category => switch (this) {
    Mode.computer => Category.computer,
    Mode.internet => Category.internet,
    Mode.phone => Category.phone,
    Mode.keys => Category.keys,
    Mode.mixed || Mode.myths => null,
  };

  List<Question> get pool => switch (this) {
    Mode.mixed => bank,
    Mode.myths => facts,
    _ => byCategory(category!),
  };

  static Mode? byName(String name) =>
      Mode.values.where((m) => m.name == name).firstOrNull;
}

const quizLength = 10;

/// Очки за верный ответ по сложности.
int pointsFor(Question q) => const [0, 3, 5, 7][q.difficulty];

/// Одна викторина: какие вопросы, что ответил, сколько времени ушло.
class TestSession {
  TestSession(this.questions, {this.mode = Mode.mixed})
    : answers = List<int?>.filled(questions.length, null);

  /// Викторина режима: вопросы разной сложности — по возрастанию, внутри
  /// уровня перемешаны. Во «Вперемешку» рубрики чередуются поровну.
  ///
  /// [seen] — история показанных вопросов (от давних к свежим): берутся
  /// сначала невиденные, и только когда они кончатся, — самые давние. Так
  /// викторины подряд не повторяются, пока хватает вопросов.
  factory TestSession.random(
    Mode mode, [
    Random? rng,
    List<String> seen = const [],
  ]) {
    final r = rng ?? Random();
    final old = seen.toSet();
    final pool = freshFirst(mode.pool, seen, (q) => q.id, r);
    final fresh = [
      for (final q in pool)
        if (!old.contains(q.id)) q,
    ];
    final picked = <Question>[];
    if (mode == Mode.mixed) {
      // Рубрики по кругу; в каждой — сначала невиденные.
      final byCat = {
        for (final c in Category.values)
          c: [
            for (final q in pool)
              if (q.category == c) q,
          ],
      };
      var round = 0;
      while (picked.length < quizLength) {
        var added = false;
        for (final c in Category.values) {
          final list = byCat[c]!;
          if (round < list.length && picked.length < quizLength) {
            picked.add(list[round]);
            added = true;
          }
        }
        if (!added) break;
        round++;
      }
      // Рубрика кончилась раньше других — свежие вопросы вместо старых.
      final stale = picked.where((q) => old.contains(q.id)).toList();
      final spare = fresh.where((q) => !picked.contains(q)).iterator;
      for (final q in stale) {
        if (!spare.moveNext()) break;
        picked[picked.indexOf(q)] = spare.current;
      }
    } else {
      // Сначала примерно 3 лёгких, 4 средних, 3 трудных из невиденных,
      // потом невиденные любые, потом самые давние.
      const plan = {1: 3, 2: 4, 3: 3};
      plan.forEach((d, n) {
        picked.addAll(fresh.where((q) => q.difficulty == d).take(n));
      });
      for (final q in [...fresh, ...pool]) {
        if (picked.length >= quizLength) break;
        if (!picked.contains(q)) picked.add(q);
      }
    }
    picked.shuffle(r);
    final ordered = [
      for (final d in [1, 2, 3]) ...picked.where((q) => q.difficulty == d),
    ];
    return TestSession(ordered.take(quizLength).toList(), mode: mode);
  }

  final Mode mode;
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

/// Звание по баллам.
Tr levelFor(int score) {
  if (score >= 90) {
    return const Tr('Цифровой мастер', 'Digital master', 'Dijital usta');
  }
  if (score >= 75) {
    return const Tr('Уверенный пользователь', 'Power user', 'Usta kullanıcı');
  }
  if (score >= 55) {
    return const Tr(
      'Опытный пользователь',
      'Skilled user',
      'Deneyimli kullanıcı',
    );
  }
  if (score >= 35) return const Tr('Ученик', 'Learner', 'Öğrenci');
  return const Tr('Новичок', 'Beginner', 'Acemi');
}

/// Загадка дня: один вопрос на всех в этот день. Номер — дни с запуска
/// игры, вопрос — по кругу в постоянном перемешанном порядке банка.
abstract final class Daily {
  static final _start = DateTime.utc(2026, 12, 1);

  /// Номер дня по местной дате устройства (с 1).
  static int dayNumber(DateTime now) {
    final local = DateTime.utc(now.year, now.month, now.day);
    return local.difference(_start).inDays + 1;
  }

  /// Постоянный порядок: по FNV-1a от id (не зависит от версии Dart и
  /// платформы, в отличие от Random с seed).
  static final List<Question> _order = [...bank]
    ..sort((a, b) => fnv1a('day:${a.id}').compareTo(fnv1a('day:${b.id}')));

  static Question questionFor(int day) =>
      _order[(day < 1 ? 0 : day - 1) % _order.length];
}

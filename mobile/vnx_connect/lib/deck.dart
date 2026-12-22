/// Колода вопросов без повторов — для всех игр серии. Без `dart:io`: её
/// можно подключать и в веб-сборку.
///
/// Игра хранит историю показанных вопросов (id, от давних к свежим). При
/// выборе сначала идут вопросы, которых игрок ещё не видел, а когда они
/// кончатся, — виденные давнее всех. Так несколько игр подряд не
/// повторяются, пока в банке хватает вопросов.
library;

import 'dart:math';

/// Порядок выбора из [pool]: сначала невиденные (вперемешку), потом
/// виденные — от самых давних к недавним.
List<T> freshFirst<T>(
  Iterable<T> pool,
  List<String> seen,
  String Function(T item) id,
  Random random,
) {
  final rank = <String, int>{for (final (i, s) in seen.indexed) s: i};
  final fresh = [
    for (final q in pool)
      if (!rank.containsKey(id(q))) q,
  ]..shuffle(random);
  final old = [
    for (final q in pool)
      if (rank.containsKey(id(q))) q,
  ]..sort((a, b) => rank[id(a)]!.compareTo(rank[id(b)]!));
  return [...fresh, ...old];
}

/// История после игры: [ids] — в конец как самые свежие, без повторов и не
/// длиннее [cap].
List<String> rememberSeen(
  List<String> seen,
  Iterable<String> ids, {
  int cap = 1000,
}) {
  final add = {...ids};
  final out = [
    for (final s in seen)
      if (!add.contains(s)) s,
    ...add,
  ];
  return out.length > cap ? out.sublist(out.length - cap) : out;
}

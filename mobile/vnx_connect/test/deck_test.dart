import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:vnx_connect/deck.dart';

void main() {
  test('five games in a row never repeat while the bank lasts', () {
    final pool = [for (var i = 0; i < 50; i++) 'q$i'];
    var seen = <String>[];
    final shown = <String>{};
    for (var game = 0; game < 5; game++) {
      final pick = freshFirst(pool, seen, (q) => q, Random(game)).take(10);
      expect(pick.where(shown.contains), isEmpty, reason: 'game $game');
      shown.addAll(pick);
      seen = rememberSeen(seen, pick);
    }
    expect(shown, hasLength(50));
    // Шестая игра — по кругу: сначала то, что было давнее всего.
    final sixth = freshFirst(pool, seen, (q) => q, Random(9)).take(10).toSet();
    expect(sixth, seen.take(10).toSet());
  });

  test('history keeps the newest last, without repeats, capped', () {
    expect(rememberSeen(['a', 'b', 'c'], ['b', 'd']), ['a', 'c', 'b', 'd']);
    expect(rememberSeen(['a', 'b', 'c'], ['d'], cap: 3), ['b', 'c', 'd']);
  });
}

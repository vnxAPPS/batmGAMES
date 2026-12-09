import 'package:flutter_test/flutter_test.dart';
import 'package:vnx_connect/vnx_connect.dart';

/// Часы, которые двигаем руками.
class FakeClock extends Stopwatch {
  int ms = 0;
  @override
  int get elapsedMilliseconds => ms;
  @override
  void start() {}
  @override
  void stop() {}
  @override
  void reset() => ms = 0;
}

void main() {
  const q = PartyQuestion(options: ['A', 'B', 'C', 'D'], answer: 1);

  test('the fastest correct answer gets 3, the next 2, the rest 1', () {
    final clock = FakeClock();
    final room = PartyRoom(clock: clock);
    final anya = room.join('Аня')!, borya = room.join('Боря')!;
    final vika = room.join('Вика')!, gleb = room.join('Глеб')!;
    room.ask(q);
    clock.ms = 300;
    room.answer(vika, round: 1, option: 2); // неверно, но быстрее всех
    clock.ms = 450;
    room.answer(borya, round: 1, option: 1);
    clock.ms = 900;
    room.answer(anya, round: 1, option: 1);
    clock.ms = 1200;
    room.answer(gleb, round: 1, option: 1);
    final r = room.reveal();
    expect(r.first, borya);
    expect([for (final c in r.correct) c.$1.name], ['Боря', 'Аня', 'Глеб']);
    expect([for (final c in r.correct) c.$2], [450, 900, 1200]);
    expect(
      {for (final p in room.players) p.name: p.score},
      {'Аня': 2, 'Боря': 3, 'Вика': 0, 'Глеб': 1},
    );
    expect(room.placeOf(borya), 1);
    expect(room.placeOf(vika), 4);
  });

  test('only the first answer to the current round counts', () {
    final room = PartyRoom(clock: FakeClock());
    final p = room.join('Аня')!;
    room.ask(q);
    expect(room.answer(p, round: 2, option: 1), isFalse, reason: 'old round');
    expect(room.answer(p, round: 1, option: 9), isFalse, reason: 'no option');
    expect(room.answer(p, round: 1, option: 0), isTrue);
    expect(room.answer(p, round: 1, option: 1), isFalse, reason: 'second try');
    expect(room.allAnswered, isTrue);
    room.reveal();
    expect(p.score, 0);
    expect(room.answer(p, round: 1, option: 1), isFalse, reason: 'revealed');
  });

  test(
    'names are trimmed, shortened and made unique; the room has a limit',
    () {
      final room = PartyRoom(maxPlayers: 3);
      expect(room.join('  Аня  ')!.name, 'Аня');
      expect(room.join('Аня')!.name, 'Аня 2');
      expect(room.join('Очень-очень длинное имя')!.name.length, 16);
      expect(room.join('Боря'), isNull, reason: 'full');
    },
  );

  test('nobody new joins mid-game, but a player comes back with the token', () {
    final room = PartyRoom(clock: FakeClock());
    final anya = room.join('Аня')!;
    room.join('Боря');
    room.ask(q);
    expect(room.join('Вика'), isNull);
    room.leave(anya);
    expect(anya.connected, isFalse);
    expect(room.players, contains(anya), reason: 'keeps the score');
    expect(room.allAnswered, isFalse, reason: 'Боря has not answered');
    expect(room.join('кто угодно', token: anya.token), same(anya));
    expect(anya.connected, isTrue);
  });

  test('in the lobby a player who leaves is gone; restart keeps players', () {
    final room = PartyRoom(clock: FakeClock());
    final anya = room.join('Аня')!;
    final borya = room.join('Боря')!;
    room.leave(anya);
    expect(room.players, [borya]);
    room.ask(q);
    room.answer(borya, round: 1, option: 1);
    room.reveal();
    room.finish();
    expect(room.phase, RoomPhase.over);
    room.restart();
    expect(room.phase, RoomPhase.lobby);
    expect(borya.score, 0);
    expect(room.round, 0);
  });

  test(
    'a player without a name gets "Player N" in the language of the screen',
    () {
      final room = PartyRoom(defaultName: (n) => 'Oyuncu $n');
      expect(room.join('')!.name, 'Oyuncu 1');
      expect(room.join('Аня')!.name, 'Аня');
      expect(room.join('   ')!.name, 'Oyuncu 3', reason: 'numbered by arrival');
      room.defaultName = (n) => 'Игрок $n';
      expect(room.join('')!.name, 'Игрок 4');
      expect(room.join('Игрок 5')!.name, 'Игрок 5');
      expect(room.join('')!.name, 'Игрок 6', reason: 'skips a taken name');
      expect(PartyRoom().join('')!.name, 'Player 1');
    },
  );
}

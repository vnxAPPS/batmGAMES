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

  test('a player who lost the token comes back by the same name', () {
    final room = PartyRoom(clock: FakeClock());
    final anya = room.join('Аня')!;
    final borya = room.join('Боря')!;
    room.ask(q);
    room.answer(anya, round: 1, option: 1);
    room.reveal();
    final score = anya.score;
    expect(score, greaterThan(0));
    // Кто на связи, того имя не забрать.
    expect(room.join('Аня'), isNull);
    room.leave(anya);
    expect(room.join('Вика'), isNull, reason: 'new players wait');
    final back = room.join('  аня ');
    expect(back, same(anya));
    expect(back!.connected, isTrue);
    expect(back.score, score);
    // Без имени — только если выбыл ровно один.
    room.leave(anya);
    expect(room.join(''), same(anya));
    room.leave(anya);
    room.leave(borya);
    expect(room.join(''), isNull);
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

  test('the host is the first player still connected', () {
    final room = PartyRoom();
    expect(room.host, isNull);
    final a = room.join('A')!;
    final b = room.join('B')!;
    expect(room.host, a);
    room.ask(const PartyQuestion(options: ['x', 'y'], answer: 0));
    room.leave(a);
    expect(room.host, b, reason: 'A dropped out mid-game');
    room.join('', token: a.token);
    expect(room.host, a, reason: 'A is back');
  });

  test('only the host can move on, and never past an open question', () async {
    final room = PartyRoom();
    final a = room.join('A')!;
    final b = room.join('B')!;
    final got = <PartyPlayer>[];
    final sub = room.nextRequests.listen(got.add);
    expect(room.requestNext(b), isFalse);
    expect(room.requestNext(a), isTrue);
    room.ask(const PartyQuestion(options: ['x', 'y'], answer: 0));
    expect(room.requestNext(a), isFalse);
    room.reveal();
    expect(room.requestNext(a), isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(got, [a, a]);
    await sub.cancel();
  });

  test('the countdown shows whole seconds and clears on the next round', () {
    var now = DateTime(2026, 12, 12, 20);
    final room = PartyRoom(now: () => now);
    room.join('A');
    room.ask(const PartyQuestion(options: ['x', 'y'], answer: 0));
    room.reveal();
    expect(room.nextIn, isNull);
    room.countdown(const Duration(seconds: 15));
    expect(room.nextIn, 15);
    now = now.add(const Duration(milliseconds: 1500));
    expect(room.nextIn, 14);
    now = now.add(const Duration(seconds: 20));
    expect(room.nextIn, 0);
    room.ask(const PartyQuestion(options: ['x', 'y'], answer: 1));
    expect(room.nextIn, isNull);
  });

  test(
    'a number question takes any number and checks it against the answer',
    () {
      final clock = FakeClock();
      final room = PartyRoom(clock: clock);
      final a = room.join('A')!;
      final b = room.join('B')!;
      final c = room.join('C')!;
      room.ask(const PartyQuestion.number(42));
      clock.ms = 900;
      expect(room.answer(a, round: 1, option: 41), isTrue);
      clock.ms = 1500;
      expect(room.answer(b, round: 1, option: 42), isTrue);
      expect(
        room.answer(c, round: 1, option: 99999999),
        isFalse,
        reason: 'too big',
      );
      final r = room.reveal();
      expect(r.right, 42);
      expect(r.first, b);
      expect(b.score, 3);
      expect(a.score, 0);
    },
  );

  // Случай с семейной игры: вкладка с прошлой игры сама вошла в новую и
  // стала «Дима В», а сам Дима, отсканировав QR заново, — «Дима В 2».
  test('a tab from an earlier game does not join the new one by itself', () {
    final room = PartyRoom(clock: FakeClock());
    expect(room.join('Дима В', token: '0123456789abcdef'), isNull);
    expect(room.refusal, JoinRefusal.stale);
    expect(room.players, isEmpty);
    final dima = room.join('Дима В')!;
    expect(dima.name, 'Дима В');
    expect(room.refusal, isNull);
  });

  test('a player who dropped out of the lobby comes back by the token', () {
    final room = PartyRoom(clock: FakeClock());
    final anya = room.join('Аня')!;
    room.leave(anya);
    expect(room.players, isEmpty);
    final back = room.join('', token: anya.token)!;
    expect(back.name, 'Аня');
    expect(back.token, anya.token, reason: 'the phone keeps its secret');
    expect(room.players, [back]);
  });

  test('the same phone with the same name is the same player', () {
    final room = PartyRoom(clock: FakeClock());
    final dima = room.join('Дима В', address: '192.168.31.20')!;
    // Второе окно того же телефона (камера открыла свой браузер).
    expect(room.join(' дима в ', address: '192.168.31.20'), same(dima));
    expect(room.players, [dima]);
    // Другой телефон с тем же именем — другой игрок.
    final other = room.join('Дима В', address: '192.168.31.21')!;
    expect(other.name, 'Дима В 2');
    // И в игре: тот же телефон забирает своего игрока, даже на связи.
    room.ask(q);
    expect(room.join('Дима В', address: '192.168.31.20'), same(dima));
    expect(room.players, hasLength(2));
  });

  test('a stale tab mid-game is refused, a lost player still comes back', () {
    final room = PartyRoom(clock: FakeClock());
    final anya = room.join('Аня')!;
    room.ask(q);
    expect(room.join('Аня', token: 'ffffffffffffffff'), isNull);
    expect(room.refusal, JoinRefusal.stale);
    room.leave(anya);
    expect(room.join('Аня'), same(anya));
    expect(room.join('Вика'), isNull);
    expect(room.refusal, JoinRefusal.started);
  });

  test('restart lets players who dropped out come back by the token', () {
    final room = PartyRoom(clock: FakeClock());
    final anya = room.join('Аня')!;
    room.join('Боря');
    room.ask(q);
    room.leave(anya);
    room.reveal();
    room.finish();
    room.restart();
    expect(room.players.map((p) => p.name), ['Боря']);
    expect(room.join('', token: anya.token)?.name, 'Аня');
  });

  test('a hint opens only on an open question and clears on the next', () {
    final room = PartyRoom(clock: FakeClock());
    room.join('Аня');
    room.showHint('early');
    expect(room.hint, isNull);
    room.ask(q);
    room.showHint('Умножь первое число само на себя');
    expect(room.hint, 'Умножь первое число само на себя');
    room.reveal();
    room.ask(q);
    expect(room.hint, isNull);
  });
}

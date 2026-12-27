// Демо vnxAIRconnect без телевизора: сервер на этом компьютере, телефоны в той
// же Wi-Fi-сети открывают адрес и играют три вопроса-примера. Игру ведёт
// ведущий — кто подключился первым — кнопками на своём телефоне; итог
// раунда сам сменяется следующим вопросом через 15 секунд.
//
// Запуск: flutter pub get && dart run tool/demo_host.dart [--loopback]
import 'dart:async';
import 'dart:io';

import 'package:vnx_connect/src/host.dart';
import 'package:vnx_connect/src/room.dart';

const questions = [
  PartyQuestion(options: ['Да, следует', 'Нет', 'Нельзя сказать'], answer: 0),
  PartyQuestion(
    options: ['Только Аня', 'Только Боря', 'Оба', 'Никто'],
    answer: 1,
  ),
  PartyQuestion(
    options: ['Ни один не отличник', 'Некоторые — не отличники'],
    answer: 1,
  ),
];

Future<void> main(List<String> args) async {
  final host = ConnectHost();
  final port = await host.start(loopbackOnly: args.contains('--loopback'));
  final ips = await ConnectHost.lanAddresses();
  stdout.writeln(
    'vnxAIRconnect: http://${ips.isEmpty ? '127.0.0.1' : ips.first}:$port/',
  );
  final room = host.room;
  Timer? auto;

  void next() {
    auto?.cancel();
    switch (room.phase) {
      case RoomPhase.lobby:
        if (room.players.isNotEmpty) room.ask(questions[0]);
      case RoomPhase.reveal:
        if (room.round < questions.length) {
          room.ask(questions[room.round]);
        } else {
          room.finish();
          stdout.writeln('игра окончена');
        }
      case RoomPhase.over:
        room.restart();
      case RoomPhase.question:
        break;
    }
  }

  // Ведущий (первый подключившийся) ведёт игру кнопкой на телефоне.
  room.nextRequests.listen((_) => next());
  room.changes.listen((_) {
    if (room.phase == RoomPhase.question && room.allAnswered) {
      final r = room.reveal();
      stdout.writeln(
        'раунд ${r.number}: первым верно ${r.first?.name ?? '—'}; '
        '${{for (final p in room.players) p.name: p.score}}',
      );
      room.countdown(autoNext);
      auto = Timer(autoNext, next);
    }
  });
}

const autoNext = Duration(seconds: 15);

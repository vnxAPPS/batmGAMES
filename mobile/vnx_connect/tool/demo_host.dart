// Демо vnxCONNECT без телевизора: сервер на этом компьютере, телефоны в той
// же Wi-Fi-сети открывают адрес и играют. Вопросы задаются по кругу из
// трёх примеров, как только подключились [игроков] человек.
//
// Запуск: flutter pub get && dart run tool/demo_host.dart [игроков] [--loopback]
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
  final need =
      int.tryParse(
        args.firstWhere((a) => !a.startsWith('-'), orElse: () => '2'),
      ) ??
      2;
  final host = ConnectHost();
  final port = await host.start(loopbackOnly: args.contains('--loopback'));
  final ips = await ConnectHost.lanAddresses();
  stdout.writeln(
    'vnxCONNECT: http://${ips.isEmpty ? '127.0.0.1' : ips.first}:$port/',
  );
  final room = host.room;
  var asked = false;
  room.changes.listen((_) {
    if (room.phase == RoomPhase.lobby &&
        room.players.length >= need &&
        !asked) {
      asked = true;
      Timer(const Duration(seconds: 1), () => room.ask(questions[0]));
    } else if (room.phase == RoomPhase.question && room.allAnswered) {
      final r = room.reveal();
      stdout.writeln(
        'раунд ${r.number}: первым верно ${r.first?.name ?? '—'}; '
        '${{for (final p in room.players) p.name: p.score}}',
      );
      Timer(const Duration(seconds: 2), () {
        if (room.round < questions.length) {
          room.ask(questions[room.round]);
        } else {
          room.finish();
          stdout.writeln('игра окончена');
        }
      });
    }
  });
}

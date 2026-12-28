import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:vnx_connect/src/controller_page.dart';
import 'package:vnx_connect/vnx_connect.dart';

/// Телефон в тесте: WebSocket и последнее состояние от телевизора.
class Phone {
  Phone._(this.ws) {
    ws.listen((data) {
      final m = jsonDecode(data as String) as Map<String, dynamic>;
      messages.add(m);
      if (m['t'] == 'state') state = m;
      if (m['t'] == 'welcome') token = m['token'] as String;
      _updates.add(null);
    });
  }

  static Future<Phone> connect(int port) async =>
      Phone._(await WebSocket.connect('ws://127.0.0.1:$port/ws'));

  final WebSocket ws;
  final messages = <Map<String, dynamic>>[];
  final _updates = StreamController<void>.broadcast();
  Map<String, dynamic> state = {};
  String? token;

  void send(Map<String, Object?> m) => ws.add(jsonEncode(m));

  /// Ждать, пока сообщение не станет таким, как нужно.
  Future<void> until(bool Function() ok) async {
    final deadline = DateTime.now().add(const Duration(seconds: 5));
    while (!ok()) {
      if (DateTime.now().isAfter(deadline)) {
        throw TimeoutException('phone state: $state');
      }
      await _updates.stream.first.timeout(
        const Duration(seconds: 5),
        onTimeout: () {},
      );
    }
  }
}

void main() {
  late ConnectHost host;
  late int port;

  setUp(() async {
    host = ConnectHost();
    port = await host.start(port: 0, loopbackOnly: true);
  });

  tearDown(() => host.stop());

  test('the TV serves the controller page to phones', () async {
    final client = HttpClient();
    final req = await client.get('127.0.0.1', port, '/');
    final res = await req.close();
    final body = await res.transform(utf8.decoder).join();
    expect(res.statusCode, 200);
    expect(res.headers.contentType?.mimeType, 'text/html');
    expect(body, contains('vnx<b>AIR</b>connect'));
    expect(body, isNot(contains('http')), reason: 'no outside files');
    final missing = await (await client.get('127.0.0.1', port, '/x')).close();
    expect(missing.statusCode, 404);
    client.close();
  });

  test(
    'three phones join, answer, and the TV picks the fastest correct',
    () async {
      final phones = [for (var i = 0; i < 3; i++) await Phone.connect(port)];
      final names = ['Аня', 'Боря', 'Вика'];
      for (final (i, p) in phones.indexed) {
        p.send({'t': 'join', 'name': names[i]});
      }
      await phones.last.until(
        () => (phones.last.state['players'] as List?)?.length == 3,
      );
      expect(phones.last.state['phase'], 'lobby');
      expect(host.room.players.map((p) => p.name), names);

      host.room.ask(
        const PartyQuestion(options: ['Да', 'Нет', 'Не знаю'], answer: 0),
      );
      for (final p in phones) {
        await p.until(() => p.state['phase'] == 'question');
        expect(p.state['options'], ['Да', 'Нет', 'Не знаю']);
      }
      phones[2].send({'t': 'answer', 'round': 1, 'option': 1});
      await phones[2].until(() => phones[2].state['answered'] == 1);
      phones[1].send({'t': 'answer', 'round': 1, 'option': 0});
      await phones[1].until(() => phones[1].state['answered'] == 0);
      phones[0].send({'t': 'answer', 'round': 1, 'option': 0});
      await phones[0].until(() => phones[0].state['answered'] == 0);
      expect(host.room.allAnswered, isTrue);

      host.room.reveal();
      for (final p in phones) {
        await p.until(() => p.state['phase'] == 'reveal');
        expect(p.state['right'], 0);
        expect(p.state['first'], 'Боря');
      }
      expect(phones[1].state['points'], 3);
      expect(phones[0].state['points'], 2);
      expect(phones[2].state['points'], 0);
      expect(phones[1].state['place'], 1);

      host.room.finish();
      await phones[0].until(() => phones[0].state['phase'] == 'over');
      expect(phones[0].state['winner'], 'Боря');
      for (final p in phones) {
        await p.ws.close();
      }
    },
  );

  test(
    'a phone that drops comes back with its token and keeps the score',
    () async {
      final a = await Phone.connect(port);
      a.send({'t': 'join', 'name': 'Аня'});
      await a.until(() => a.token != null && a.state['phase'] == 'lobby');
      final b = await Phone.connect(port);
      b.send({'t': 'join', 'name': 'Боря'});
      await b.until(() => b.state['phase'] == 'lobby');
      host.room.ask(const PartyQuestion(options: ['x', 'y'], answer: 1));
      await a.until(() => a.state['phase'] == 'question');
      a.send({'t': 'answer', 'round': 1, 'option': 1});
      await a.until(() => a.state['answered'] == 1);
      host.room.reveal();
      await a.until(() => a.state['phase'] == 'reveal');
      await a.ws.close();
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(host.room.players.first.connected, isFalse);

      final again = await Phone.connect(port);
      again.send({'t': 'join', 'name': 'Аня', 'token': a.token});
      await again.until(() => again.state['phase'] == 'reveal');
      expect(again.state['score'], 3);
      expect(host.room.players.first.connected, isTrue);

      // Новый игрок посреди игры не входит.
      final late = await Phone.connect(port);
      late.send({'t': 'join', 'name': 'Вика'});
      await late.until(() => late.messages.any((m) => m['t'] == 'refused'));
      expect(late.messages.last, {'t': 'refused', 'why': 'started'});
      for (final p in [b, again, late]) {
        await p.ws.close();
      }
    },
  );

  test('junk from a phone is ignored', () async {
    final p = await Phone.connect(port);
    p.ws.add('not json');
    p.ws.add(jsonEncode([1, 2, 3]));
    p.ws.add('x' * 2000);
    p.send({'t': 'answer', 'round': 1, 'option': 0}); // ещё не в игре
    p.send({'t': 'join', 'name': 42});
    await p.until(() => p.state['phase'] == 'lobby');
    expect(host.room.players.single.name, 'Player 1');
    await p.ws.close();
  });

  test('private addresses only go into the QR code', () {
    expect(ConnectHost.isPrivate('192.168.1.5'), isTrue);
    expect(ConnectHost.isPrivate('10.0.0.2'), isTrue);
    expect(ConnectHost.isPrivate('172.20.1.1'), isTrue);
    expect(ConnectHost.isPrivate('172.32.1.1'), isFalse);
    expect(ConnectHost.isPrivate('8.8.8.8'), isFalse);
    expect(ConnectHost.isPrivate('127.0.0.1'), isFalse);
  });

  test('the screen checks itself and counts requests from phones', () async {
    expect(await host.reachable('127.0.0.1'), isTrue);
    expect(await isScreen('127.0.0.1', port), isTrue);
    expect(host.requests, 0, reason: 'self-checks are not phones');
    final ticks = <void>[];
    final sub = host.activity.listen(ticks.add);
    final client = HttpClient();
    await (await client.get('127.0.0.1', port, '/')).close();
    await (await client.get('127.0.0.1', port, '/favicon.ico')).close();
    client.close();
    await Future<void>.delayed(Duration.zero);
    expect(host.requests, 2);
    expect(ticks.length, 2);
    await sub.cancel();
  });

  test('startOn skips a busy port and verifies the one it keeps', () async {
    final busy = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    final other = ConnectHost();
    final got = await other.startOn(
      '127.0.0.1',
      ports: [busy.port, 0],
      loopbackOnly: true,
    );
    expect(got, isNotNull);
    expect(got, isNot(busy.port));
    expect(await other.reachable('127.0.0.1'), isTrue);
    // Чужой экран отвечает, но не «этот запуск».
    expect(await isScreen('127.0.0.1', port), isTrue);
    await other.stop();
    await busy.close();
  });

  test('startOn gives up when its own address does not answer', () async {
    final other = ConnectHost();
    final got = await other.startOn(
      '192.168.255.254',
      ports: [0],
      loopbackOnly: true,
    );
    expect(got, isNull);
    expect(other.running, isFalse);
  });

  test('the only outgoing check never leaves the home network', () async {
    expect(await lanCheck('8.8.8.8', 53), isNull);
    expect(await lanCheck('example.com', 80), isNull);
    expect(await isScreen('1.1.1.1', 80), isFalse);
  });

  test('a typed screen address is read the way it shows on the TV', () {
    expect(parseScreenAddress('192.168.31.213:55555'), (
      ip: '192.168.31.213',
      port: 55555,
    ));
    expect(parseScreenAddress(' http://192.168.31.213:8091/ '), (
      ip: '192.168.31.213',
      port: 8091,
    ));
    expect(parseScreenAddress('HTTP://10.0.0.7:55555/'), (
      ip: '10.0.0.7',
      port: 55555,
    ));
    expect(parseScreenAddress('192.168.1.5'), (ip: '192.168.1.5', port: 55555));
    expect(parseScreenAddress('8.8.8.8:55555'), isNull);
    expect(parseScreenAddress('192.168.1.300:55555'), isNull);
    expect(parseScreenAddress('192.168.1.'), isNull);
    expect(parseScreenAddress('tv.local:55555'), isNull);
    expect(parseScreenAddress('192.168.1.5:99999'), isNull);
  });

  test('ports are easy to type: five equal digits first', () {
    expect(ConnectHost.ports, [55555, 44444, 33333, 22222, 11111, 0]);
    expect(defaultScreenPort, 55555);
  });

  test('phones learn who is the host; only the host phone moves on', () async {
    final a = await Phone.connect(port);
    a.send({'t': 'join', 'name': 'Аня'});
    await a.until(() => a.state['phase'] == 'lobby');
    final b = await Phone.connect(port);
    b.send({'t': 'join', 'name': 'Боря'});
    await b.until(() => (b.state['players'] as List?)?.length == 2);
    expect(b.state['host'], isFalse);
    expect(b.state['hostName'], 'Аня');
    await a.until(() => a.state['host'] == true);
    final asks = <PartyPlayer>[];
    final sub = host.room.nextRequests.listen(asks.add);
    b.send({'t': 'next'});
    a.send({'t': 'next'});
    final deadline = DateTime.now().add(const Duration(seconds: 5));
    while (asks.isEmpty && DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(asks.map((p) => p.name), ['Аня']);
    // Отсчёт до следующего вопроса доходит до телефонов.
    host.room.ask(const PartyQuestion(options: ['x', 'y'], answer: 0));
    host.room.reveal();
    host.room.countdown(const Duration(seconds: 15));
    await b.until(() => b.state['nextIn'] != null);
    expect(b.state['nextIn'], inInclusiveRange(14, 15));
    await sub.cancel();
    await a.ws.close();
    await b.ws.close();
  });

  test('a number question reaches phones without options', () async {
    final a = await Phone.connect(port);
    a.send({'t': 'join', 'name': 'Аня'});
    await a.until(() => a.state['phase'] == 'lobby');
    host.room.ask(const PartyQuestion.number(17));
    await a.until(() => a.state['phase'] == 'question');
    expect(a.state['numeric'], isTrue);
    expect(a.state['options'], isEmpty);
    a.send({'t': 'answer', 'round': 1, 'option': 17});
    await a.until(() => a.state['answered'] == 17);
    host.room.reveal();
    await a.until(() => a.state['phase'] == 'reveal');
    expect(a.state['right'], 17);
    expect(a.state['points'], 3);
    await a.ws.close();
  });

  test(
    'a second window of the same player closes the first for good',
    () async {
      final a = await Phone.connect(port);
      a.send({'t': 'join', 'name': 'Аня'});
      await a.until(() => a.token != null);
      final b = await Phone.connect(port);
      b.send({'t': 'join', 'name': '', 'token': a.token});
      await b.until(() => b.state['name'] == 'Аня');
      await a.ws.done.timeout(const Duration(seconds: 5));
      expect(a.ws.closeCode, ConnectHost.replacedCode);
      expect(host.room.players, hasLength(1));
      // Окно с того же адреса и с тем же именем, без секрета, — тоже Аня.
      final c = await Phone.connect(port);
      c.send({'t': 'join', 'name': 'аня'});
      await c.until(() => c.state['name'] == 'Аня');
      await b.ws.done.timeout(const Duration(seconds: 5));
      expect(host.room.players, hasLength(1));
      await c.ws.close();
    },
  );

  test(
    'a tab with a secret from an earlier game is asked to tap Play',
    () async {
      final a = await Phone.connect(port);
      a.send({'t': 'join', 'name': 'Дима', 'token': '0123456789abcdef'});
      await a.until(() => a.messages.any((m) => m['t'] == 'refused'));
      expect(a.messages.last, {'t': 'refused', 'why': 'stale'});
      expect(host.room.players, isEmpty);
      await a.ws.close();
    },
  );

  test('phones get the question text and the hint', () async {
    final a = await Phone.connect(port);
    a.send({'t': 'join', 'name': 'Аня'});
    await a.until(() => a.state['phase'] == 'lobby');
    expect(a.state.containsKey('text'), isFalse);
    host.room.ask(
      const PartyQuestion(options: ['x', 'y'], answer: 0, text: 'Все кошки?'),
    );
    await a.until(() => a.state['phase'] == 'question');
    expect(a.state['text'], 'Все кошки?');
    expect(a.state.containsKey('hint'), isFalse);
    host.room.showHint('Подумай о собаках');
    await a.until(() => a.state['hint'] == 'Подумай о собаках');
    host.room.reveal();
    await a.until(() => a.state['phase'] == 'reveal');
    expect(a.state['text'], 'Все кошки?', reason: 'still there on the result');
    expect(a.state.containsKey('hint'), isFalse);
    await a.ws.close();
  });

  test(
    'phones get the question, the options and the hint in every language',
    () async {
      final a = await Phone.connect(port);
      a.send({'t': 'join', 'name': 'Аня'});
      await a.until(() => a.state['phase'] == 'lobby');
      expect(a.state.containsKey('i18n'), isFalse);
      host.room.ask(
        const PartyQuestion(
          options: ['Да', 'Нет'],
          answer: 0,
          text: 'Все кошки?',
          translations: {
            'ru': PartyText(text: 'Все кошки?', options: ['Да', 'Нет']),
            'en': PartyText(text: 'All cats?', options: ['Yes', 'No']),
            'tr': PartyText(text: 'Bütün kediler?', options: ['Evet', 'Hayır']),
            // Не тот язык и не столько вариантов — не уходят на телефон.
            'xx-bad': PartyText(text: '?', options: ['a', 'b']),
            'de': PartyText(text: 'Alle Katzen?', options: ['Ja']),
          },
        ),
      );
      await a.until(() => a.state['phase'] == 'question');
      expect(a.state['i18n'], {
        'ru': {
          'text': 'Все кошки?',
          'options': ['Да', 'Нет'],
        },
        'en': {
          'text': 'All cats?',
          'options': ['Yes', 'No'],
        },
        'tr': {
          'text': 'Bütün kediler?',
          'options': ['Evet', 'Hayır'],
        },
      });
      host.room.showHint(
        'Подумай о собаках',
        translations: {'en': 'Think of dogs', 'tr': 'Köpekleri düşün'},
      );
      await a.until(() => a.state['hints'] != null);
      expect(a.state['hints'], {
        'en': 'Think of dogs',
        'tr': 'Köpekleri düşün',
      });
      host.room.reveal();
      await a.until(() => a.state['phase'] == 'reveal');
      expect(
        (a.state['i18n'] as Map)['en'],
        isNotNull,
        reason: 'the result keeps the question in the phone language',
      );
      expect(a.state.containsKey('hints'), isFalse);
      host.room.ask(const PartyQuestion(options: ['x', 'y'], answer: 1));
      expect(host.room.hints, isEmpty, reason: 'a new question, no old hint');
      await a.until(() => a.state['round'] == 2);
      expect(a.state.containsKey('i18n'), isFalse);
      await a.ws.close();
    },
  );

  test('every phone gets the final standings, with its own row', () async {
    final a = await Phone.connect(port);
    a.send({'t': 'join', 'name': 'Аня'});
    await a.until(() => a.state['phase'] == 'lobby');
    final b = await Phone.connect(port);
    b.send({'t': 'join', 'name': 'Боря'});
    await b.until(() => b.state['phase'] == 'lobby');
    final c = await Phone.connect(port);
    c.send({'t': 'join', 'name': 'Вика'});
    await c.until(() => c.state['phase'] == 'lobby');
    host.room.ask(const PartyQuestion(options: ['x', 'y'], answer: 0));
    await a.until(() => a.state['phase'] == 'question');
    b.send({'t': 'answer', 'round': 1, 'option': 0});
    await b.until(() => b.state['answered'] == 0);
    c.send({'t': 'answer', 'round': 1, 'option': 1});
    await c.until(() => c.state['answered'] == 1);
    host.room.reveal();
    await a.until(() => a.state['phase'] == 'reveal');
    expect(a.state.containsKey('standings'), isFalse);
    host.room.finish();
    await a.until(() => a.state['phase'] == 'over');
    await c.until(() => c.state['phase'] == 'over');
    expect(a.state['standings'], [
      {'name': 'Боря', 'score': 3, 'place': 1},
      {'name': 'Аня', 'score': 0, 'place': 2, 'me': true},
      {'name': 'Вика', 'score': 0, 'place': 2},
    ]);
    expect(
      (c.state['standings'] as List).where((r) => (r as Map)['me'] == true),
      [
        {'name': 'Вика', 'score': 0, 'place': 2, 'me': true},
      ],
    );
    expect(a.state['place'], 2);
    for (final p in [a, b, c]) {
      await p.ws.close();
    }
  });

  test('the controller page has the question strip and the replaced view', () {
    expect(controllerPage, contains('id="qbar"'));
    expect(controllerPage, contains('vnxc-q-open'));
    expect(controllerPage, contains('e.code===4001'));
    expect(controllerPage, contains("m.why==='stale'"));
    expect(controllerPage, contains('id="fRows"'), reason: 'final table');
    expect(controllerPage, contains('s.i18n'), reason: 'phone language');
    expect(controllerPage, contains('wantJoin'), reason: 'early Play tap');
    expect(ConnectHost.pingInterval, const Duration(seconds: 10));
  });
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnx_connect/vnx_connect.dart';
import 'package:vnxlogic/connect/connect.dart';
import 'package:vnxlogic/connect/join_screen.dart';
import 'package:vnxlogic/connect/party_screen.dart';
import 'package:vnxlogic/l10n.dart';
import 'package:vnxlogic/logic/bank.dart';
import 'package:vnxlogic/logic/core.dart';
import 'package:vnxlogic/results.dart';
import 'package:vnxlogic/results_scope.dart';
import 'package:vnxlogic/screens/home_screen.dart';
import 'package:vnxlogic/theme.dart';
import 'package:vnxlogic/widgets/common.dart';

/// Сервер без сокетов: комната настоящая, адрес — выдуманный.
class FakeParty extends PartyController {
  FakeParty({this.url = 'http://192.168.1.5:55555/'});

  final String? url;
  bool stopped = false;
  int hits = 0;
  final ticks = StreamController<void>.broadcast();

  @override
  int get requests => hits;

  @override
  Stream<void> get activity => ticks.stream;

  @override
  Future<String?> start() async => url;

  @override
  Future<void> stop() async => stopped = true;
}

Future<Widget> _app(Widget home, {Locale locale = const Locale('en')}) async {
  SharedPreferences.setMockInitialValues({});
  final results = Results(await SharedPreferences.getInstance());
  return ResultsScope(
    results: results,
    child: MaterialApp(
      theme: buildTheme(),
      locale: locale,
      supportedLocales: const [Locale('en'), Locale('ru'), Locale('tr')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: home,
    ),
  );
}

void _still(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('vnxAIRconnect is hidden in settings, one tap from the home gear', (
    tester,
  ) async {
    _still(tester);
    _size(tester, const Size(411, 731));
    await tester.pumpWidget(await _app(const HomeScreen()));
    await tester.pumpAndSettle();
    expect(find.text('vnxAIRconnect'), findsNothing, reason: 'hidden by default');
    await tester.tap(find.byKey(const Key('settings')));
    await tester.pumpAndSettle();
    expect(connectAvailable, isTrue, reason: 'tests run where dart:io is');
    expect(find.byKey(const Key('vnxconnect')), findsOneWidget);
    expect(find.text('vnxAIRconnect'), findsOneWidget);

    // На телефоне — не второй QR-код, а вход в игру на телевизоре.
    await tester.tap(find.byKey(const Key('vnxconnect')));
    await tester.pump();
    await tester.pump();
    expect(find.byType(JoinScreen), findsOneWidget);
    expect(find.byType(QrView), findsNothing);
    expect(find.text('Open the camera'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('without Wi-Fi the screen says so and offers to retry', (
    tester,
  ) async {
    _still(tester);
    await tester.pumpWidget(
      await _app(PartyScreen(controller: FakeParty(url: null))),
    );
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('No home network'), findsOneWidget);
    expect(find.byKey(const Key('retry')), findsOneWidget);
  });

  for (final size in const [Size(960, 540), Size(360, 760)]) {
    testWidgets('a whole game on ${size.width.toInt()}×${size.height.toInt()}: '
        'lobby, first correct, time up, results, again', (tester) async {
      _still(tester);
      _size(tester, size);
      final q1 = bank.firstWhere((q) => q.options.length >= 3);
      final q2 = bank.lastWhere((q) => q.options.length >= 2);
      final party = FakeParty();
      final room = party.room;
      await tester.pumpWidget(
        await _app(PartyScreen(controller: party, questions: [q1, q2])),
      );
      await tester.pump();
      await tester.pump();

      // Лобби: крупный QR-код (адрес заглавными — сетка мельче), адрес
      // словами, шаги; без игроков кнопка не горит.
      final qr = tester.widget<QrView>(find.byType(QrView));
      expect(qr.data, 'HTTP://192.168.1.5:55555/');
      expect(qr.size, greaterThanOrEqualTo(size.width > 600 ? 330 : 280));
      // Адрес словами; последнее число — в рамке: его и набирают.
      expect(
        tester.widget<PartyAddress>(find.byKey(const Key('url'))).address,
        'http://192.168.1.5:55555',
      );
      expect(
        find.descendant(
          of: find.byKey(const Key('url-last')),
          matching: find.text('5'),
        ),
        findsOneWidget,
      );
      expect(find.text('How to join'), findsOneWidget);
      expect(find.textContaining('4. When everyone is in'), findsOneWidget);
      expect(find.byKey(const Key('unverified')), findsNothing);
      expect(find.text('Players: 0 of 8'), findsOneWidget);
      expect(find.text('Waiting for players…'), findsOneWidget);
      expect(find.text('Start the game'), findsNothing);
      expect(
        tester
            .widget<PrimaryButton>(find.byKey(const Key('start-party')))
            .onPressed,
        isNull,
      );
      expect(find.text('Requests from phones: 0'), findsOneWidget);
      party.hits = 2;
      party.ticks.add(null);
      await tester.pump();
      await tester.pump();
      expect(find.text('Requests from phones: 2'), findsOneWidget);
      expect(tester.takeException(), isNull);

      final anya = room.join('Аня')!;
      final borya = room.join('Боря')!;
      await tester.pump();
      await tester.pump();
      expect(find.text('Players: 2 of 8'), findsOneWidget);
      expect(find.text('Start the game'), findsOneWidget);
      expect(find.text('Waiting for players…'), findsNothing);

      // Вопрос 1: оба ответили — сразу итог раунда.
      await tester.ensureVisible(find.byKey(const Key('start-party')));
      await tester.tap(find.byKey(const Key('start-party')));
      await tester.pump();
      expect(find.text('Question 1 of 2'), findsOneWidget);
      expect(find.text('Answered: 0 of 2'), findsOneWidget);
      expect(room.question!.options.length, q1.options.length);
      expect(room.question!.text, contains(q1.prompt.en));
      // Буквы вариантов — ровным столбиком.
      final letters = [
        for (var i = 0; i < q1.options.length && i < 4; i++)
          tester.getTopLeft(find.text('ABCD'[i])).dx,
      ];
      if (q1.options.every((o) => o.text.en.length > 14)) {
        expect(letters.toSet(), hasLength(1), reason: '$letters');
      }
      expect(tester.takeException(), isNull);
      // Всю игру в углу — адрес и QR: кто вышел, вернётся.
      expect(find.byKey(const Key('rejoin')), findsOneWidget);
      if (size.width > 600) {
        expect(find.text('192.168.1.5:55555'), findsOneWidget);
      }
      await tester.tap(find.byKey(const Key('rejoin')));
      await tester.pump();
      expect(find.byKey(const Key('rejoin-qr')), findsOneWidget);
      expect(find.text('Back to the game'), findsWidgets);
      expect(tester.takeException(), isNull, reason: 'the big QR fits');
      await tester.tap(find.byKey(const Key('rejoin-close')));
      await tester.pump();
      expect(find.byKey(const Key('rejoin-qr')), findsNothing);
      room.answer(borya, round: 1, option: q1.answer);
      await tester.pump();
      expect(find.text('Answered: 1 of 2'), findsOneWidget);
      room.answer(anya, round: 1, option: (q1.answer + 1) % q1.options.length);
      await tester.pump();
      await tester.pump();
      expect(room.phase, RoomPhase.reveal);
      expect(find.textContaining('First correct: Боря'), findsOneWidget);
      if (size.width > 600) {
        // На телевизоре итог раунда виден сразу, без прокрутки.
        final top = tester.getTopLeft(find.byKey(const Key('round-result')));
        expect(top.dy, lessThan(size.height / 2));
      }
      expect(find.text(q1.explanation.en), findsOneWidget);
      expect(borya.score, 3);
      // Медаль — у того, у кого больше очков.
      expect(find.byKey(const Key('medal')), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Вопрос 2: никто не ответил — время вышло.
      await tester.ensureVisible(find.byKey(const Key('party-next')));
      await tester.tap(find.byKey(const Key('party-next')));
      await tester.pump();
      expect(find.text('Question 2 of 2'), findsOneWidget);
      for (var i = 0; i < partySeconds; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      await tester.pump();
      expect(find.text('Nobody got it right'), findsOneWidget);
      expect(find.text('Results · 15'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Итоги и новая игра с теми же игроками.
      await tester.ensureVisible(find.byKey(const Key('party-next')));
      await tester.tap(find.byKey(const Key('party-next')));
      await tester.pump();
      expect(find.text('Winner: Боря'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.byKey(const Key('party-again')));
      await tester.tap(find.byKey(const Key('party-again')));
      await tester.pump();
      expect(room.phase, RoomPhase.lobby);
      expect(find.text('Players: 2 of 8'), findsOneWidget);
      expect(borya.score, 0);

      // Уход с экрана останавливает сервер.
      await tester.pumpWidget(const SizedBox());
      expect(party.stopped, isTrue);
    });
  }

  testWidgets('the host phone runs the game; a round result moves on by '
      'itself', (tester) async {
    _still(tester);
    _size(tester, const Size(960, 540));
    final q1 = bank.firstWhere((q) => q.options.length >= 3);
    final q2 = bank.lastWhere((q) => q.options.length >= 2);
    final party = FakeParty();
    final room = party.room;
    await tester.pumpWidget(
      await _app(PartyScreen(controller: party, questions: [q1, q2])),
    );
    await tester.pump();
    await tester.pump();
    final anya = room.join('Аня')!;
    final borya = room.join('Боря')!;
    await tester.pump();
    await tester.pump();

    // Ведущий — кто подключился первым; у него звёздочка.
    expect(room.host, anya);
    expect(find.byIcon(Icons.star_rounded), findsOneWidget);
    expect(find.byKey(const Key('host-starts')), findsOneWidget);

    // Начать может только ведущий.
    expect(room.requestNext(borya), isFalse);
    expect(room.requestNext(anya), isTrue);
    await tester.pump();
    await tester.pump();
    expect(find.text('Question 1 of 2'), findsOneWidget);
    expect(room.requestNext(anya), isFalse, reason: 'no skipping a question');

    room.answer(anya, round: 1, option: q1.answer);
    room.answer(borya, round: 1, option: q1.answer);
    await tester.pump();
    await tester.pump();
    expect(room.phase, RoomPhase.reveal);
    expect(room.nextIn, 15);
    expect(find.text('Next · 15'), findsOneWidget);
    expect(find.byKey(const Key('host-next')), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Никто ничего не нажал — через 15 секунд следующий вопрос.
    await tester.pump(const Duration(seconds: 14));
    expect(room.phase, RoomPhase.reveal);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.text('Question 2 of 2'), findsOneWidget);
    expect(room.nextIn, isNull);

    // Время вышло → итог → ведущий: итоги → ведущий: новая игра.
    for (var i = 0; i < partySeconds; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pump();
    expect(room.phase, RoomPhase.reveal);
    expect(room.requestNext(anya), isTrue);
    await tester.pump();
    await tester.pump();
    expect(room.phase, RoomPhase.over);
    expect(find.text('Winner: Аня'), findsOneWidget);
    expect(room.requestNext(anya), isTrue);
    await tester.pump();
    await tester.pump();
    expect(room.phase, RoomPhase.lobby);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the lobby reads in Russian', (tester) async {
    _still(tester);
    _size(tester, const Size(960, 540));
    await tester.pumpWidget(
      await _app(
        PartyScreen(controller: FakeParty()),
        locale: const Locale('ru'),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('Игроки: 0 из 8'), findsOneWidget);
    expect(find.text('Ждём игроков…'), findsOneWidget);
    expect(find.text('Как подключиться'), findsOneWidget);
    expect(find.text('Обращений от телефонов: 0'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the screen warns when it could not check its own address', (
    tester,
  ) async {
    _still(tester);
    _size(tester, const Size(960, 540));
    final party = FakeParty()..verified = false;
    await tester.pumpWidget(await _app(PartyScreen(controller: party)));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('unverified')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('joining from a phone', () {
    Future<(List<String>, List<(String, int)>)> pumpJoin(
      WidgetTester tester, {
      bool camera = true,
      bool reachable = true,
      Locale locale = const Locale('en'),
    }) async {
      _still(tester);
      _size(tester, const Size(360, 760));
      final opened = <String>[];
      final checked = <(String, int)>[];
      await tester.pumpWidget(
        await _app(
          JoinScreen(
            openCamera: () async => camera,
            openUrl: (url) async {
              opened.add(url);
              return true;
            },
            check: (ip, port) async {
              checked.add((ip, port));
              return reachable;
            },
            localAddresses: () async => ['192.168.31.57'],
          ),
          locale: locale,
        ),
      );
      await tester.pump();
      await tester.pump();
      return (opened, checked);
    }

    testWidgets('the address starts with the phone’s own network', (
      tester,
    ) async {
      await pumpJoin(tester);
      final field = tester.widget<TextField>(find.byKey(const Key('address')));
      expect(field.controller!.text, '192.168.31.');
      expect(tester.takeException(), isNull);
    });

    testWidgets('the camera button opens the camera or says it could not', (
      tester,
    ) async {
      await pumpJoin(tester, camera: false);
      await tester.tap(find.byKey(const Key('open-camera')));
      await tester.pump();
      expect(find.byKey(const Key('no-camera')), findsOneWidget);
    });

    testWidgets('a reachable screen opens the controller in the browser', (
      tester,
    ) async {
      final (opened, checked) = await pumpJoin(tester);
      await tester.enterText(
        find.byKey(const Key('address')),
        '192.168.31.213:55555',
      );
      await tester.ensureVisible(find.byKey(const Key('join-connect')));
      await tester.tap(find.byKey(const Key('join-connect')));
      await tester.pump();
      await tester.pump();
      expect(checked, [('192.168.31.213', 55555)]);
      expect(opened, ['http://192.168.31.213:55555/']);
      expect(
        find.text('Connected: opening the controller in the browser.'),
        findsOneWidget,
      );
    });

    testWidgets('the phone remembers the last game and goes back in one tap', (
      tester,
    ) async {
      final (opened, checked) = await pumpJoin(tester);
      expect(find.byKey(const Key('join-last')), findsNothing);
      await tester.enterText(
        find.byKey(const Key('address')),
        '192.168.31.213:55555',
      );
      await tester.ensureVisible(find.byKey(const Key('join-connect')));
      await tester.tap(find.byKey(const Key('join-connect')));
      await tester.pump();
      await tester.pump();
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(lastScreenKey), '192.168.31.213:55555');

      // Вышли из игры, снова открыли vnxAIRconnect: одна кнопка — и обратно.
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        ResultsScope(
          results: Results(prefs),
          child: MaterialApp(
            theme: buildTheme(),
            locale: const Locale('en'),
            supportedLocales: const [Locale('en'), Locale('ru'), Locale('tr')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            home: JoinScreen(
              openCamera: () async => true,
              openUrl: (url) async {
                opened.add(url);
                return true;
              },
              check: (ip, port) async => true,
              localAddresses: () async => ['192.168.31.57'],
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('join-last')), findsOneWidget);
      expect(find.text('Screen 192.168.31.213:55555'), findsOneWidget);
      opened.clear();
      await tester.tap(find.byKey(const Key('join-last')));
      await tester.pump();
      await tester.pump();
      expect(opened, ['http://192.168.31.213:55555/']);
    });

    testWidgets('an unreachable screen points at VPN and Wi-Fi', (
      tester,
    ) async {
      final (opened, _) = await pumpJoin(
        tester,
        reachable: false,
        locale: const Locale('ru'),
      );
      await tester.enterText(
        find.byKey(const Key('address')),
        '192.168.31.213',
      );
      await tester.ensureVisible(find.byKey(const Key('join-connect')));
      await tester.tap(find.byKey(const Key('join-connect')));
      await tester.pump();
      await tester.pump();
      expect(opened, isEmpty);
      final said = tester
          .widget<Text>(find.byKey(const Key('join-status')))
          .data!;
      expect(said, contains('192.168.31.213:55555'));
      expect(said, contains('VPN'));
    });

    testWidgets('a wrong address shows what it should look like', (
      tester,
    ) async {
      final (_, checked) = await pumpJoin(tester, locale: const Locale('tr'));
      await tester.enterText(find.byKey(const Key('address')), '8.8.8.8');
      await tester.ensureVisible(find.byKey(const Key('join-connect')));
      await tester.tap(find.byKey(const Key('join-connect')));
      await tester.pump();
      expect(checked, isEmpty, reason: 'never leaves the home network');
      expect(find.textContaining('Adres ekrandaki gibi'), findsOneWidget);
    });
  });

  testWidgets('a player without a name is "Oyuncu 1" on a Turkish screen', (
    tester,
  ) async {
    _still(tester);
    _size(tester, const Size(960, 540));
    final party = FakeParty();
    await tester.pumpWidget(
      await _app(PartyScreen(controller: party), locale: const Locale('tr')),
    );
    await tester.pump();
    await tester.pump();
    expect(party.room.join('')!.name, 'Oyuncu 1');
    expect(party.room.join('Ayşe')!.name, 'Ayşe');
    expect(party.room.join('  ')!.name, 'Oyuncu 3');
    await tester.pump();
    await tester.pump();
    expect(find.text('Oyuncular: 3 / 8'), findsOneWidget);
    expect(find.text('Oyunu başlat'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('…and "Игрок 1" on a Russian one', (tester) async {
    _still(tester);
    final party = FakeParty();
    await tester.pumpWidget(
      await _app(PartyScreen(controller: party), locale: const Locale('ru')),
    );
    await tester.pump();
    expect(party.room.join('')!.name, 'Игрок 1');
  });

  testWidgets('option letters stand in one column on the TV', (tester) async {
    _still(tester);
    _size(tester, const Size(1280, 720));
    final q = bank.firstWhere(
      (q) =>
          q.options.length == 4 &&
          q.options.every((o) => o.text.ru.length > 14) &&
          q.options.map((o) => o.text.ru.length).toSet().length > 2,
    );
    final party = FakeParty();
    final room = party.room;
    await tester.pumpWidget(
      await _app(
        PartyScreen(controller: party, questions: [q]),
        locale: const Locale('ru'),
      ),
    );
    await tester.pump();
    await tester.pump();
    room.join('Аня');
    await tester.pump();
    await tester.pump();
    await tester.ensureVisible(find.byKey(const Key('start-party')));
    await tester.tap(find.byKey(const Key('start-party')));
    await tester.pump();
    expect(room.phase, RoomPhase.question);
    final xs = [
      for (final c in 'ABCD'.split('')) tester.getTopLeft(find.text(c)).dx,
    ];
    expect(xs.toSet(), hasLength(1), reason: '$xs');
    // Вопрос уходит и на телефоны — строкой, которую можно развернуть.
    expect(room.question!.text, contains(q.prompt.ru));
    expect(tester.takeException(), isNull);
  });

  test('every question reaches phones whole in all three languages', () {
    for (final q in bank) {
      final pq = partyQuestion(q, const L10n(Lang.ru));
      expect(pq.translations.keys, ['ru', 'en', 'tr'], reason: q.id);
      for (final lang in Lang.values) {
        final t = pq.translations[lang.name]!;
        expect(t.options, [for (final o in q.options) o.text.of(lang)]);
        expect(t.text, contains(q.prompt.of(lang)), reason: q.id);
        for (final line in q.premises) {
          expect(t.text, contains(line.of(lang)), reason: q.id);
        }
      }
      expect(pq.options, pq.translations['ru']!.options);
      expect(pq.text, pq.translations['ru']!.text);
    }
  });
}

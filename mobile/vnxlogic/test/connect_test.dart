import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnx_connect/vnx_connect.dart';
import 'package:vnxlogic/connect/connect.dart';
import 'package:vnxlogic/connect/party_screen.dart';
import 'package:vnxlogic/logic/bank.dart';
import 'package:vnxlogic/results.dart';
import 'package:vnxlogic/results_scope.dart';
import 'package:vnxlogic/screens/home_screen.dart';
import 'package:vnxlogic/theme.dart';

/// Сервер без сокетов: комната настоящая, адрес — выдуманный.
class FakeParty extends PartyController {
  FakeParty({this.url = 'http://192.168.1.5:8090/'});

  final String? url;
  bool stopped = false;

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
  testWidgets('vnxCONNECT is hidden in settings, one tap from the home gear', (
    tester,
  ) async {
    _still(tester);
    _size(tester, const Size(411, 731));
    await tester.pumpWidget(await _app(const HomeScreen()));
    await tester.pumpAndSettle();
    expect(find.text('vnxCONNECT'), findsNothing, reason: 'hidden by default');
    await tester.tap(find.byKey(const Key('settings')));
    await tester.pumpAndSettle();
    expect(connectAvailable, isTrue, reason: 'tests run where dart:io is');
    expect(find.byKey(const Key('vnxconnect')), findsOneWidget);
    expect(find.text('vnxCONNECT'), findsOneWidget);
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

      // Лобби: QR-код и адрес; без игроков начать нельзя.
      expect(find.byType(QrView), findsOneWidget);
      expect(find.text('http://192.168.1.5:8090/'), findsOneWidget);
      expect(find.text('Players: 0 of 8'), findsOneWidget);
      await tester.ensureVisible(find.byKey(const Key('start-party')));
      await tester.tap(find.byKey(const Key('start-party')));
      await tester.pump();
      expect(find.byKey(const Key('need-players')), findsOneWidget);
      expect(tester.takeException(), isNull);

      final anya = room.join('Аня')!;
      final borya = room.join('Боря')!;
      await tester.pump();
      expect(find.text('Players: 2 of 8'), findsOneWidget);
      expect(find.byKey(const Key('need-players')), findsNothing);

      // Вопрос 1: оба ответили — сразу итог раунда.
      await tester.ensureVisible(find.byKey(const Key('start-party')));
      await tester.tap(find.byKey(const Key('start-party')));
      await tester.pump();
      expect(find.text('Question 1 of 2'), findsOneWidget);
      expect(find.text('Answered: 0 of 2'), findsOneWidget);
      expect(room.question!.options.length, q1.options.length);
      expect(tester.takeException(), isNull);
      room.answer(borya, round: 1, option: q1.answer);
      await tester.pump();
      expect(find.text('Answered: 1 of 2'), findsOneWidget);
      room.answer(anya, round: 1, option: (q1.answer + 1) % q1.options.length);
      await tester.pump();
      await tester.pump();
      expect(room.phase, RoomPhase.reveal);
      expect(find.textContaining('First correct: Боря'), findsOneWidget);
      expect(find.text(q1.explanation.en), findsOneWidget);
      expect(borya.score, 3);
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
      expect(find.text('Results'), findsOneWidget);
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
    expect(find.text('Начать игру'), findsOneWidget);
    expect(tester.takeException(), isNull);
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
}

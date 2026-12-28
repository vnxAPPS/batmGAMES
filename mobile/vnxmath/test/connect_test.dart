import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnx_connect/deck.dart';
import 'package:vnx_connect/vnx_connect.dart';
import 'package:vnxmath/connect/connect.dart';
import 'package:vnxmath/connect/join_screen.dart';
import 'package:vnxmath/connect/party_screen.dart';
import 'package:vnxmath/progress.dart';
import 'package:vnxmath/progress_scope.dart';
import 'package:vnxmath/puzzles/levels.dart';
import 'package:vnxmath/puzzles/model.dart';
import 'package:vnxmath/screens/home_screen.dart';
import 'package:vnxmath/theme.dart';
import 'package:vnxmath/widgets/common.dart';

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
  final progress = Progress(
    await SharedPreferences.getInstance(),
    levels.length,
  );
  return ProgressScope(
    progress: progress,
    child: MaterialApp(
      theme: buildTheme(),
      locale: locale,
      supportedLocales: const [Locale('en'), Locale('ru')],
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
  testWidgets('vnxAIRconnect sits behind the home gear; a phone gets the join '
      'screen, not a second QR code', (tester) async {
    _still(tester);
    _size(tester, const Size(411, 731));
    await tester.pumpWidget(await _app(const HomeScreen()));
    await tester.pumpAndSettle();
    expect(find.text('vnxAIRconnect'), findsNothing, reason: 'hidden by default');
    await tester.tap(find.byKey(const Key('settings')));
    await tester.pumpAndSettle();
    expect(connectAvailable, isTrue, reason: 'tests run where dart:io is');
    await tester.tap(find.byKey(const Key('vnxconnect')));
    await tester.pump();
    await tester.pump();
    expect(find.byType(JoinScreen), findsOneWidget);
    expect(find.byType(QrView), findsNothing);
    expect(find.text('Open the camera'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final size in const [Size(960, 540), Size(360, 760)]) {
    testWidgets('a whole game on ${size.width.toInt()}×${size.height.toInt()}: '
        'phones type numbers, the host runs it, rounds move on by themselves', (
      tester,
    ) async {
      _still(tester);
      _size(tester, size);
      final q1 = levels[3];
      final q2 = levels[40];
      final party = FakeParty();
      final room = party.room;
      await tester.pumpWidget(
        await _app(PartyScreen(controller: party, questions: [q1, q2])),
      );
      await tester.pump();
      await tester.pump();

      // Лобби: крупный QR-код, адрес, шаги; без игроков кнопка не горит.
      expect(find.byType(QrView), findsOneWidget);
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
      expect(find.text('Waiting for players…'), findsOneWidget);
      expect(
        tester
            .widget<MintButton>(find.byKey(const Key('start-party')))
            .onPressed,
        isNull,
      );

      final anya = room.join('Аня')!;
      final borya = room.join('Боря')!;
      await tester.pump();
      await tester.pump();
      expect(find.text('Start the game'), findsOneWidget);
      expect(room.host, anya);

      // Ведущий начинает с телефона; вопрос — числовой.
      expect(room.requestNext(borya), isFalse);
      expect(room.requestNext(anya), isTrue);
      await tester.pump();
      await tester.pump();
      expect(find.text('Riddle 1 of 2'), findsOneWidget);
      expect(room.question!.numeric, isTrue);
      expect(
        find.text('Type the number for “?” on your phone'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
      // Всю игру в углу — адрес и QR: кто вышел, вернётся.
      expect(find.byKey(const Key('rejoin')), findsOneWidget);
      if (size.width > 600) {
        expect(find.text('192.168.1.5:55555'), findsOneWidget);
      }
      await tester.tap(find.byKey(const Key('rejoin')));
      await tester.pump();
      expect(find.byKey(const Key('rejoin-qr')), findsOneWidget);
      expect(tester.takeException(), isNull, reason: 'the big QR fits');
      await tester.tap(find.byKey(const Key('rejoin-close')));
      await tester.pump();
      expect(find.byKey(const Key('rejoin-qr')), findsNothing);

      room.answer(anya, round: 1, option: q1.answer + 1);
      room.answer(borya, round: 1, option: q1.answer);
      await tester.pump();
      await tester.pump();
      expect(room.phase, RoomPhase.reveal);
      expect(find.textContaining('First correct: Боря'), findsOneWidget);
      expect(find.text(q1.solution.en), findsOneWidget);
      expect(borya.score, 3);
      if (size.width > 600) {
        final top = tester.getTopLeft(find.byKey(const Key('round-result')));
        expect(top.dy, lessThan(size.height / 2));
      }
      expect(find.text('Next · 15'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Никто не нажал «Дальше» — через 15 секунд вторая загадка.
      await tester.pump(const Duration(seconds: 15));
      await tester.pump();
      expect(find.text('Riddle 2 of 2'), findsOneWidget);

      // Время вышло — никто не ответил; ведущий: итоги, новая игра.
      // Сложная загадка — больше времени; на середине — подсказка.
      final total = partySecondsFor(q2);
      expect(total, 75);
      expect(room.question!.text, contains(q2.task.en));
      expect(find.byKey(const Key('party-hint')), findsNothing);
      for (var i = 0; i < total - total ~/ 2; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      await tester.pump();
      expect(find.byKey(const Key('party-hint')), findsOneWidget);
      expect(room.hint, q2.hint.en);
      // Телефон с другим языком видит подсказку на своём.
      expect(room.hints, {
        'ru': q2.hint.ru,
        'en': q2.hint.en,
        'tr': q2.hint.tr,
      });
      expect(tester.takeException(), isNull);
      for (var i = 0; i < total ~/ 2; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      await tester.pump();
      expect(find.text('Nobody got it right'), findsOneWidget);
      expect(room.requestNext(anya), isTrue);
      await tester.pump();
      await tester.pump();
      expect(find.text('Winner: Боря'), findsOneWidget);
      expect(room.requestNext(anya), isTrue);
      await tester.pump();
      await tester.pump();
      expect(room.phase, RoomPhase.lobby);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox());
      expect(party.stopped, isTrue);
    });
  }

  testWidgets('the lobby reads in Russian; nameless players are «Игрок N»', (
    tester,
  ) async {
    _still(tester);
    _size(tester, const Size(960, 540));
    final party = FakeParty();
    await tester.pumpWidget(
      await _app(PartyScreen(controller: party), locale: const Locale('ru')),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('Ждём игроков…'), findsOneWidget);
    expect(find.text('Как подключиться'), findsOneWidget);
    expect(party.room.join('')!.name, 'Игрок 1');
    expect(tester.takeException(), isNull);
  });

  testWidgets('a phone that cannot reach the screen points at VPN and Wi-Fi', (
    tester,
  ) async {
    _still(tester);
    _size(tester, const Size(360, 760));
    final opened = <String>[];
    await tester.pumpWidget(
      await _app(
        JoinScreen(
          openCamera: () async => false,
          openUrl: (url) async {
            opened.add(url);
            return true;
          },
          check: (ip, port) async => false,
          localAddresses: () async => ['192.168.31.57'],
        ),
        locale: const Locale('ru'),
      ),
    );
    await tester.pump();
    await tester.pump();
    final field = tester.widget<TextField>(find.byKey(const Key('address')));
    expect(field.controller!.text, '192.168.31.');
    await tester.enterText(find.byKey(const Key('address')), '192.168.31.213');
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

  testWidgets('the phone remembers the last game and goes back in one tap', (
    tester,
  ) async {
    _still(tester);
    _size(tester, const Size(360, 760));
    final opened = <String>[];
    Widget join() => JoinScreen(
      openCamera: () async => true,
      openUrl: (url) async {
        opened.add(url);
        return true;
      },
      check: (ip, port) async => true,
      localAddresses: () async => ['192.168.31.57'],
    );
    await tester.pumpWidget(await _app(join()));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('join-last')), findsNothing);
    await tester.enterText(find.byKey(const Key('address')), '192.168.31.213');
    await tester.ensureVisible(find.byKey(const Key('join-connect')));
    await tester.tap(find.byKey(const Key('join-connect')));
    await tester.pump();
    await tester.pump();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(lastScreenKey), '192.168.31.213:55555');

    // Вышли из игры, снова открыли vnxAIRconnect: одна кнопка — и обратно.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      ProgressScope(
        progress: Progress(prefs, levels.length),
        child: MaterialApp(
          theme: buildTheme(),
          locale: const Locale('en'),
          supportedLocales: const [Locale('en'), Locale('ru')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: join(),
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

  test('riddles get more time the harder they are', () {
    expect(partySecondsFor(levels.first), 45);
    expect(partySecondsFor(levels[19]), 45);
    expect(partySecondsFor(levels[25]), 60);
    expect(partySecondsFor(levels[40]), 75);
    expect(partySecondsFor(levels.last), 75);
    // Ряд 1, 2, 5, 14, 41 — тот, на который всем не хватило времени.
    final hard = levels.firstWhere(
      (p) => p is SequencePuzzle && p.answer == 122,
    );
    expect(partySecondsFor(hard), 75);
  });

  test(
    'phones get the riddle in words; division reads as a colon in Russian',
    () {
      final grid = levels.whereType<GridPuzzle>().first;
      expect(partyText(grid, Lang.ru), contains('\n'));
      final seq = levels.whereType<SequencePuzzle>().first;
      expect(partyText(seq, Lang.en), endsWith('2, 4, 6, 8, ?'));
      final div = levels.whereType<ShapesPuzzle>().firstWhere(
        (p) => p.equations.any((e) => e.left.any((t) => t.op == '÷')),
      );
      expect(partyText(div, Lang.ru), contains('▲ : ●'));
      expect(partyText(div, Lang.en), contains('▲ ÷ ●'));
      expect(opText('×', Lang.ru), '×');
    },
  );

  test('every riddle reaches phones in all three languages', () {
    for (final p in levels) {
      final q = partyQuestion(p, Lang.en);
      expect(q.numeric, isTrue);
      expect(q.answer, p.answer);
      expect(q.text, partyText(p, Lang.en));
      expect(q.translations.keys, ['ru', 'en', 'tr']);
      for (final l in Lang.values) {
        expect(q.translations[l.name]!.text, partyText(p, l));
        expect(q.translations[l.name]!.text, contains(p.task.of(l)));
      }
      expect(partyHints(p)['tr'], p.hint.tr);
    }
  });

  test('ten vnxAIRconnect games in a row never repeat a riddle', () {
    var seen = <String>[];
    final shown = <String>{};
    for (var game = 0; game < levels.length ~/ partyRounds; game++) {
      final ps = partyPuzzles(seen, math.Random(game));
      expect(ps, hasLength(partyRounds));
      final ids = ps.map(partyId).toList();
      expect(ids.where(shown.contains), isEmpty, reason: 'game $game');
      shown.addAll(ids);
      seen = rememberSeen(seen, ids);
      // Сложность растёт: каждая следующая — из более дальней части.
      final order = ps.map(levels.indexOf).toList();
      expect(order, [...order]..sort());
    }
    expect(shown, hasLength(levels.length));
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnxmath/main.dart';
import 'package:vnxmath/progress.dart';
import 'package:vnxmath/progress_scope.dart';
import 'package:vnxmath/puzzles/daily.dart';
import 'package:vnxmath/puzzles/levels.dart';
import 'package:vnxmath/screens/home_screen.dart';
import 'package:vnxmath/screens/puzzle_screen.dart';
import 'package:vnxmath/theme.dart';

Future<Progress> _progress([Map<String, Object> initial = const {}]) async {
  SharedPreferences.setMockInitialValues(initial);
  return Progress(await SharedPreferences.getInstance(), levels.length);
}

void _still(WidgetTester tester) {
  // Фон анимирован бесконечно; с отключёнными анимациями он стоит, и
  // pumpAndSettle завершается.
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

Future<void> _type(WidgetTester tester, String digits) async {
  for (final d in digits.split('')) {
    await tester.tap(find.byKey(Key('key-$d')));
    await tester.pump();
  }
}

void main() {
  testWidgets('первый уровень: неверно, потом верно, переход дальше',
      (tester) async {
    _still(tester);
    final progress = await _progress();
    await tester.pumpWidget(VnxMathApp(progress: progress));
    await tester.pumpAndSettle();

    expect(find.text('Play'), findsOneWidget);
    await tester.tap(find.byKey(const Key('play')));
    await tester.pumpAndSettle();
    expect(find.text('Level 1'), findsOneWidget);

    await _type(tester, '9');
    await tester.tap(find.byKey(const Key('check')));
    await tester.pumpAndSettle();
    expect(find.text('Not yet. Try again'), findsOneWidget);
    expect(progress.isSolved(0), isFalse);

    await _type(tester, '10');
    expect(find.text('10'), findsWidgets);
    await tester.tap(find.byKey(const Key('check')));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    // После верного ответа показано объяснение задачи.
    expect(find.text(levels[0].explanation.en), findsOneWidget);
    expect(progress.isSolved(0), isTrue);
    expect(progress.usedHint(0), isFalse);

    await tester.tap(find.byKey(const Key('next')));
    await tester.pumpAndSettle();
    expect(find.text('Level 2'), findsOneWidget);
  });

  testWidgets('подсказка и показ ответа отмечают уровень', (tester) async {
    _still(tester);
    final progress = await _progress();
    await tester.pumpWidget(VnxMathApp(progress: progress));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('play')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('hint')));
    await tester.pumpAndSettle();
    expect(find.text(levels[0].hint.en), findsOneWidget);
    await tester.tap(find.text('Show answer'));
    await tester.pumpAndSettle();
    expect(find.text(levels[0].solution.en), findsOneWidget);

    await _type(tester, '${levels[0].answer}');
    await tester.tap(find.byKey(const Key('check')));
    await tester.pumpAndSettle();
    expect(progress.isSolved(0), isTrue);
    expect(progress.usedHint(0), isTrue);
  });

  testWidgets('русский интерфейс', (tester) async {
    _still(tester);
    tester.platformDispatcher.localesTestValue = const [Locale('ru')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(VnxMathApp(progress: await _progress()));
    await tester.pumpAndSettle();
    expect(find.text('Играть'), findsOneWidget);
    expect(find.text('Математические загадки'), findsOneWidget);
  });

  testWidgets('прогресс сохраняется и открывает следующий уровень',
      (tester) async {
    final progress = await _progress({'solved': ['0', '1']});
    expect(progress.solvedCount, 2);
    expect(progress.firstUnsolved, 2);
    expect(progress.isUnlocked(2), isTrue);
    expect(progress.isUnlocked(3), isFalse);
  });

  // Каждый уровень на маленьком и большом экране и на каждом языке:
  // переполнение раскладки в тестах — ошибка, так что вылезающая за край
  // задача здесь упадёт. Турецкие фразы обычно длиннее английских.
  for (final locale in const [Locale('en'), Locale('ru'), Locale('tr')]) {
  for (final size in const [Size(320, 640), Size(360, 760), Size(430, 932)]) {
    testWidgets('все уровни помещаются на экране ${size.width}×${size.height} '
        '${locale.languageCode}',
        (tester) async {
      _still(tester);
      tester.view.physicalSize = size * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final progress = await _progress();
      for (var i = 0; i < levels.length; i++) {
        await tester.pumpWidget(ProgressScope(
          progress: progress,
          child: MaterialApp(
            theme: buildTheme(),
            locale: locale,
            supportedLocales: const [Locale('en'), Locale('ru'), Locale('tr')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            home: PuzzleScreen(key: ValueKey(i), level: i),
          ),
        ));
        await tester.pump();
        expect(tester.takeException(), isNull, reason: 'уровень ${i + 1}');
        // Длинный ввод тоже должен помещаться в клетку «?».
        await _type(tester, '8888');
        expect(tester.takeException(), isNull, reason: 'уровень ${i + 1}, ввод');
      }
    });
  }
  }

  testWidgets('турецкий интерфейс', (tester) async {
    _still(tester);
    tester.platformDispatcher.localesTestValue = const [Locale('tr')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(VnxMathApp(progress: await _progress()));
    await tester.pumpAndSettle();
    expect(find.text('Oyna'), findsOneWidget);
    expect(find.text('Matematik bilmeceleri'), findsOneWidget);
  });

  Widget app(Progress progress, Widget home, {Locale locale = const Locale('en')}) =>
      ProgressScope(
        progress: progress,
        child: MaterialApp(
          theme: buildTheme(),
          locale: locale,
          supportedLocales: const [Locale('en'), Locale('ru'), Locale('tr')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: home,
        ),
      );

  testWidgets('загадка дня: карточка на главной, разгадка, серия дней', (
    tester,
  ) async {
    _still(tester);
    final progress = await _progress();
    var today = DateTime(2026, 12, 30, 9);
    final day = Daily.dayNumber(today);
    expect(day, 5);
    await tester.pumpWidget(app(progress, HomeScreen(now: () => today)));
    await tester.pumpAndSettle();
    expect(find.text('Riddle of the day #5'), findsOneWidget);
    expect(find.text('A new riddle every day'), findsOneWidget);

    await tester.tap(find.byKey(const Key('daily')));
    await tester.pumpAndSettle();
    expect(find.text('Riddle of the day #5'), findsOneWidget);
    await _type(tester, '${Daily.puzzleFor(day).answer}');
    await tester.tap(find.byKey(const Key('check')));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    expect(find.text('Day streak: 1'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
    // Уровни загадка дня не трогает.
    expect(progress.solvedCount, 0);

    await tester.tap(find.byKey(const Key('next')));
    await tester.pumpAndSettle();
    expect(find.text('Solved! A new one comes tomorrow · Day streak: 1'),
        findsOneWidget);

    // Назавтра — новая загадка, серия продолжается.
    today = today.add(const Duration(days: 1));
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(app(progress, HomeScreen(now: () => today)));
    await tester.pumpAndSettle();
    expect(find.text('Riddle of the day #6'), findsOneWidget);
    expect(find.text('A new riddle every day · Day streak: 1'), findsOneWidget);
    await progress.recordDaily(6, right: true);
    expect(progress.streakOn(6), 2);
  });

  testWidgets('загадка дня с показанным ответом серию не продолжает', (
    tester,
  ) async {
    _still(tester);
    final progress = await _progress();
    await tester.pumpWidget(app(progress, const PuzzleScreen.daily(day: 7)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('hint')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show answer'));
    await tester.pumpAndSettle();
    await _type(tester, '${Daily.puzzleFor(7).answer}');
    await tester.tap(find.byKey(const Key('check')));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    expect(find.textContaining('Day streak'), findsNothing);
    expect(progress.dailyDone(7), isTrue);
    expect(progress.dailyRight, isFalse);
    expect(progress.streakOn(7), 0);
  });

  // Загадки дня тоже помещаются на любом экране и на каждом языке.
  for (final locale in const [Locale('en'), Locale('ru'), Locale('tr')]) {
    testWidgets('загадки дня помещаются на экране 320×640 '
        '${locale.languageCode}', (tester) async {
      _still(tester);
      tester.view.physicalSize = const Size(320, 640) * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final progress = await _progress();
      for (var d = 1; d <= 60; d++) {
        await tester.pumpWidget(
          app(progress, PuzzleScreen.daily(key: ValueKey(d), day: d),
              locale: locale),
        );
        await tester.pump();
        expect(tester.takeException(), isNull, reason: 'день $d');
        await _type(tester, '888');
        expect(tester.takeException(), isNull, reason: 'день $d, ввод');
      }
    });
  }

  for (final size in const [Size(320, 640), Size(360, 760), Size(430, 932)]) {
    testWidgets('главная помещается на экране ${size.width}×${size.height}', (
      tester,
    ) async {
      _still(tester);
      tester.view.physicalSize = size * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      for (final locale in const [Locale('en'), Locale('ru'), Locale('tr')]) {
        await tester.pumpWidget(app(await _progress(), const HomeScreen(),
            locale: locale));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: locale.languageCode);
        // «Играть» виден сразу, без прокрутки.
        final play = tester.getRect(find.byKey(const Key('play')));
        expect(play.bottom, lessThanOrEqualTo(size.height),
            reason: locale.languageCode);
      }
    });
  }
}

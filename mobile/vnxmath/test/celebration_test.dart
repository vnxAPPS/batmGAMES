import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:vnxmath/main.dart';
import 'package:vnxmath/progress.dart';
import 'package:vnxmath/progress_scope.dart';
import 'package:vnxmath/puzzles/levels.dart';
import 'package:vnxmath/screens/puzzle_screen.dart';
import 'package:vnxmath/theme.dart';
import 'package:vnxmath/widgets/confetti.dart';

Future<Progress> _progress([Map<String, Object> initial = const {}]) async {
  SharedPreferences.setMockInitialValues(initial);
  return Progress(await SharedPreferences.getInstance(), levels.length);
}

void _still(WidgetTester tester) {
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
  test(
    'best times are kept per level; only a faster solve is a record',
    () async {
      final p = await _progress();
      expect(p.bestMs(3), isNull);
      expect(await p.recordTime(3, 24000), isFalse, reason: 'first solve');
      expect(p.bestMs(3), 24000);
      expect(await p.recordTime(3, 30000), isFalse);
      expect(p.bestMs(3), 24000);
      expect(await p.recordTime(3, 19000), isTrue);
      // Переживает перезапуск.
      final again = Progress(
        await SharedPreferences.getInstance(),
        levels.length,
      );
      expect(again.bestMs(3), 19000);
      await again.reset();
      expect(again.bestMs(3), isNull);
    },
  );

  testWidgets('a solved level shows the result card: time, no hints, first '
      'try; a faster solve says «New record!»', (tester) async {
    _still(tester);
    final progress = await _progress({
      'times': ['0:999999'],
    });
    await tester.pumpWidget(VnxMathApp(progress: progress));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('play')));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    await _type(tester, '${levels[0].answer}');
    await tester.tap(find.byKey(const Key('check')));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    expect(find.byKey(const Key('stats')), findsOneWidget);
    expect(find.text('No hints'), findsOneWidget);
    expect(find.text('First try'), findsOneWidget);
    expect(find.text('New record!'), findsOneWidget);
    expect(progress.bestMs(0), lessThan(999999));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a correct answer fires confetti over the whole screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    final progress = await _progress();
    await tester.pumpWidget(
      ProgressScope(
        progress: progress,
        child: MaterialApp(
          theme: buildTheme(),
          supportedLocales: const [Locale('en'), Locale('ru')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: const PuzzleScreen(level: 0),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await _type(tester, '${levels[0].answer}');
    await tester.tap(find.byKey(const Key('check')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    ConfettiPainter painter() =>
        tester
                .widget<CustomPaint>(find.byKey(const Key('confetti')).last)
                .painter!
            as ConfettiPainter;
    expect(painter().active, isTrue);
    expect(painter().count, 100);
    await tester.pump(Confetti.duration);
    await tester.pump();
    expect(painter().active, isFalse);
    expect(tester.takeException(), isNull);
  });
}

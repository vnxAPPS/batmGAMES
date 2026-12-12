import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnxbiology/device.dart';
import 'package:vnxbiology/logic/questions.dart';
import 'package:vnxbiology/logic/session.dart';
import 'package:vnxbiology/main.dart';
import 'package:vnxbiology/results.dart';
import 'package:vnxbiology/results_scope.dart';
import 'package:vnxbiology/screens/home_screen.dart';
import 'package:vnxbiology/screens/test_screen.dart';
import 'package:vnxbiology/theme.dart';
import 'package:vnxbiology/widgets/question_view.dart';

Future<Results> _results([Map<String, Object> initial = const {}]) async {
  SharedPreferences.setMockInitialValues(initial);
  return Results(await SharedPreferences.getInstance());
}

void _still(WidgetTester tester) {
  // Фон анимирован бесконечно; с отключёнными анимациями он стоит.
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

void _screen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

Widget _app(
  Results results,
  Widget home, {
  Locale locale = const Locale('en'),
}) => ResultsScope(
  results: results,
  child: MaterialApp(
    theme: buildTheme(),
    locale: locale,
    supportedLocales: const [Locale('en'), Locale('ru'), Locale('tr')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    home: home,
  ),
);

Question _current(WidgetTester tester) =>
    tester.widget<QuestionView>(find.byType(QuestionView)).question;

Future<void> _answerAll(WidgetTester tester, {required bool right}) async {
  for (var i = 0; i < quizLength; i++) {
    final q = _current(tester);
    final pick = right ? q.answer : (q.answer + 1) % q.options.length;
    await tester.ensureVisible(find.byKey(Key('option-$pick')));
    await tester.tap(find.byKey(Key('option-$pick')));
    await tester.pump(const Duration(milliseconds: 300));
    if (!right) {
      expect(find.text('Incorrect'), findsOneWidget);
      await tester.ensureVisible(find.byKey(const Key('show-answer')));
      await tester.tap(find.byKey(const Key('show-answer')));
      await tester.pump(const Duration(milliseconds: 300));
    } else {
      expect(find.text('Correct!'), findsOneWidget);
    }
    await tester.ensureVisible(find.byKey(const Key('next')));
    await tester.tap(find.byKey(const Key('next')));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));
  }
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home shows the riddle of the day and all six modes', (
    tester,
  ) async {
    _still(tester);
    _screen(tester, const Size(360, 760));
    final results = await _results();
    await tester.pumpWidget(
      _app(results, HomeScreen(now: () => DateTime(2026, 12, 12, 9))),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('A quiz about living things'), findsOneWidget);
    expect(find.text('Riddle of the day #12'), findsOneWidget);
    for (final m in Mode.values) {
      expect(find.byKey(Key('mode-${m.name}')), findsOneWidget, reason: m.name);
    }
    expect(find.text('Plants'), findsOneWidget);
    expect(find.text('Fact or myth'), findsOneWidget);
  });

  testWidgets('a perfect plants quiz gives 100, the top level and a record', (
    tester,
  ) async {
    _still(tester);
    final results = await _results();
    await tester.pumpWidget(VnxBiologyApp(results: results));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('mode-flora')));
    await tester.tap(find.byKey(const Key('mode-flora')));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 10'), findsOneWidget);
    expect(_current(tester).category, Category.flora);

    await _answerAll(tester, right: true);
    expect(find.text('Your result'), findsOneWidget);
    expect(find.text('Nature expert'), findsOneWidget);
    expect(find.textContaining('10 of 10 correct'), findsOneWidget);
    expect(find.textContaining('New best'), findsOneWidget);
    expect(results.best(Mode.flora), 100);
    expect(results.best(Mode.fauna), isNull);

    await tester.ensureVisible(find.byKey(const Key('home')));
    await tester.tap(find.byKey(const Key('home')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('best-flora')), findsOneWidget);
  });

  testWidgets('all answers wrong gives 0 and keeps the old record', (
    tester,
  ) async {
    _still(tester);
    final results = await _results({'best-mixed': 64});
    await tester.pumpWidget(VnxBiologyApp(results: results));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('mode-mixed')));
    await tester.tap(find.byKey(const Key('mode-mixed')));
    await tester.pumpAndSettle();
    await _answerAll(tester, right: false);
    expect(find.text('Beginner'), findsOneWidget);
    expect(find.textContaining('New best'), findsNothing);
    expect(results.best(Mode.mixed), 64);
    expect(results.testsTaken, 1);
  });

  testWidgets('fact or myth shows the statement and two answers', (
    tester,
  ) async {
    _still(tester);
    final results = await _results();
    await tester.pumpWidget(VnxBiologyApp(results: results));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('mode-myths')));
    await tester.tap(find.byKey(const Key('mode-myths')));
    await tester.pumpAndSettle();
    final q = _current(tester);
    expect(q.kind, Kind.fact);
    expect(find.text(q.statement!.en), findsOneWidget);
    expect(find.text('Fact or myth?'), findsOneWidget);
    expect(find.byKey(const Key('option-2')), findsNothing);
  });

  testWidgets('leaving the quiz asks first and saves nothing', (tester) async {
    _still(tester);
    final results = await _results();
    await tester.pumpWidget(VnxBiologyApp(results: results));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('mode-human')));
    await tester.tap(find.byKey(const Key('mode-human')));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Leave the quiz?'), findsOneWidget);
    await tester.tap(find.byKey(const Key('leave')));
    await tester.pumpAndSettle();
    expect(find.text('Riddle of the day', findRichText: true), findsNothing);
    expect(find.byKey(const Key('mode-human')), findsOneWidget);
    expect(results.testsTaken, 0);
  });

  testWidgets('the riddle of the day counts the first answer and builds a '
      'streak', (tester) async {
    _still(tester);
    final results = await _results();
    final day = Daily.dayNumber(DateTime(2026, 12, 12));
    await tester.pumpWidget(
      _app(results, HomeScreen(now: () => DateTime(2026, 12, 12, 9))),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('daily')));
    await tester.pumpAndSettle();
    final q = Daily.questionFor(day);
    expect(_current(tester), same(q));
    await tester.ensureVisible(find.byKey(Key('option-${q.answer}')));
    await tester.tap(find.byKey(Key('option-${q.answer}')));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    expect(results.dailyDone(day), isTrue);
    expect(results.streakOn(day), 1);
    await tester.ensureVisible(find.byKey(const Key('next')));
    await tester.tap(find.byKey(const Key('next')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Solved!'), findsOneWidget);
    expect(find.textContaining('Day streak: 1'), findsOneWidget);
  });

  group('every question fits and renders', () {
    for (final size in const [Size(320, 640), Size(360, 760), Size(430, 932)]) {
      for (final locale in const [Locale('en'), Locale('ru'), Locale('tr')]) {
        testWidgets(
          '${size.width.toInt()}×${size.height.toInt()} ${locale.languageCode}',
          (tester) async {
            _still(tester);
            _screen(tester, size);
            final results = await _results();
            for (final q in bank) {
              await tester.pumpWidget(
                _app(
                  results,
                  TestScreen(key: ValueKey(q.id), session: TestSession([q])),
                  locale: locale,
                ),
              );
              await tester.pump();
              expect(tester.takeException(), isNull, reason: q.id);
              for (var i = 0; i < q.options.length; i++) {
                expect(
                  find.byKey(Key('option-$i')),
                  findsOneWidget,
                  reason: '${q.id} option $i',
                );
              }
              // «Неверно» и показанный ответ с разбором тоже помещаются.
              final wrong = (q.answer + 1) % q.options.length;
              await tester.ensureVisible(find.byKey(Key('option-$wrong')));
              await tester.tap(find.byKey(Key('option-$wrong')));
              await tester.pump();
              expect(tester.takeException(), isNull, reason: '${q.id} wrong');
              await tester.ensureVisible(find.byKey(const Key('show-answer')));
              await tester.tap(find.byKey(const Key('show-answer')));
              await tester.pump();
              expect(tester.takeException(), isNull, reason: '${q.id} shown');
              expect(find.byKey(const Key('next')), findsOneWidget);
            }
          },
        );
      }
    }
  });

  for (final locale in const [Locale('en'), Locale('ru'), Locale('tr')]) {
    for (final size in const [Size(320, 640), Size(960, 540)]) {
      testWidgets('home fits ${size.width.toInt()}×${size.height.toInt()} '
          '${locale.languageCode}', (tester) async {
        _still(tester);
        _screen(tester, size);
        final results = await _results({'best-flora': 100, 'best-myths': 7});
        await tester.pumpWidget(
          _app(
            results,
            HomeScreen(now: () => DateTime(2027, 3, 1)),
            locale: locale,
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('on a TV the remote opens the riddle and then a mode', (
    tester,
  ) async {
    _still(tester);
    Device.isTv = true;
    addTearDown(() => Device.isTv = false);
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final results = await _results();
    await tester.pumpWidget(VnxBiologyApp(results: results, tv: true));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    // Фокус на загадке дня: «ОК» открывает её.
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.byType(QuestionView), findsOneWidget);
    // Стрелка вниз доходит до вариантов, «ОК» выбирает.
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(
      find.text('Correct!').evaluate().length +
          find.text('Incorrect').evaluate().length,
      1,
    );
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    // Фокус вернулся на загадку; вниз — первый режим, «ОК» — викторина.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 10'), findsOneWidget);
  });

  testWidgets('dialogs on a TV stay compact', (tester) async {
    _still(tester);
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final results = await _results();
    await tester.pumpWidget(VnxBiologyApp(results: results, tv: true));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('about')));
    await tester.pumpAndSettle();
    expect(
      tester.getSize(find.byKey(const Key('app-dialog'))).width,
      lessThanOrEqualTo(400),
    );
  });

  testWidgets('a wrong answer offers to try again; the first answer counts', (
    tester,
  ) async {
    _still(tester);
    final results = await _results();
    final q = bank.firstWhere((q) => q.options.length >= 3);
    final session = TestSession([q, q]);
    await tester.pumpWidget(_app(results, TestScreen(session: session)));
    await tester.pumpAndSettle();
    final wrong = (q.answer + 1) % q.options.length;
    await tester.tap(find.byKey(Key('option-$wrong')));
    await tester.pumpAndSettle();
    expect(find.text('Incorrect'), findsOneWidget);
    expect(find.byKey(const Key('try-again')), findsOneWidget);
    expect(find.text(q.explanation.en), findsNothing);
    await tester.tap(find.byKey(const Key('try-again')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(Key('option-${q.answer}')));
    await tester.tap(find.byKey(Key('option-${q.answer}')));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    expect(find.text(q.explanation.en), findsOneWidget);
    expect(session.answers.first, wrong, reason: 'the first try is scored');
    expect(session.correctCount, 0);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnxinformatics/device.dart';
import 'package:vnxinformatics/logic/questions.dart';
import 'package:vnxinformatics/logic/session.dart';
import 'package:vnxinformatics/main.dart';
import 'package:vnxinformatics/results.dart';
import 'package:vnxinformatics/results_scope.dart';
import 'package:vnxinformatics/screens/home_screen.dart';
import 'package:vnxinformatics/screens/test_screen.dart';
import 'package:vnxinformatics/theme.dart';
import 'package:vnxinformatics/widgets/question_view.dart';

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
    expect(find.text('Computers and phones made simple'), findsOneWidget);
    expect(find.text('Riddle of the day #12'), findsOneWidget);
    for (final m in Mode.values) {
      expect(find.byKey(Key('mode-${m.name}')), findsOneWidget, reason: m.name);
    }
    expect(find.text('Computer'), findsOneWidget);
    expect(find.text('Fact or myth'), findsOneWidget);
  });

  testWidgets('a perfect computer quiz gives 100, the top level and a record', (
    tester,
  ) async {
    _still(tester);
    final results = await _results();
    await tester.pumpWidget(VnxInformaticsApp(results: results));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('mode-computer')));
    await tester.tap(find.byKey(const Key('mode-computer')));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 10'), findsOneWidget);
    expect(_current(tester).category, Category.computer);

    await _answerAll(tester, right: true);
    expect(find.text('Your result'), findsOneWidget);
    expect(find.text('Digital master'), findsOneWidget);
    expect(find.textContaining('10 of 10 correct'), findsOneWidget);
    expect(find.textContaining('New best'), findsOneWidget);
    expect(results.best(Mode.computer), 100);
    expect(results.best(Mode.internet), isNull);

    await tester.ensureVisible(find.byKey(const Key('home')));
    await tester.tap(find.byKey(const Key('home')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('best-computer')), findsOneWidget);
  });

  testWidgets('all answers wrong gives 0 and keeps the old record', (
    tester,
  ) async {
    _still(tester);
    final results = await _results({'best-mixed': 64});
    await tester.pumpWidget(VnxInformaticsApp(results: results));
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
    await tester.pumpWidget(VnxInformaticsApp(results: results));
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
    await tester.pumpWidget(VnxInformaticsApp(results: results));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('mode-phone')));
    await tester.tap(find.byKey(const Key('mode-phone')));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Leave the quiz?'), findsOneWidget);
    await tester.tap(find.byKey(const Key('leave')));
    await tester.pumpAndSettle();
    expect(find.text('Riddle of the day', findRichText: true), findsNothing);
    expect(find.byKey(const Key('mode-phone')), findsOneWidget);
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
        final results = await _results({'best-computer': 100, 'best-myths': 7});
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

  // С настоящим шрифтом Manrope, как на телевизоре: названия и подсказки
  // режимов не обрезаются многоточием ни на одном языке. Экран чуть уже
  // настоящего (960): на эмуляторе Android TV текст выходит немного шире.
  for (final locale in const [Locale('en'), Locale('ru'), Locale('tr')]) {
    testWidgets('mode cards on a TV show whole texts ${locale.languageCode}', (
      tester,
    ) async {
      final font = FontLoader('Manrope')
        ..addFont(rootBundle.load('assets/fonts/Manrope.ttf'));
      await font.load();
      _still(tester);
      Device.isTv = true;
      addTearDown(() => Device.isTv = false);
      _screen(tester, const Size(880, 540));
      final results = await _results();
      await tester.pumpWidget(
        _app(
          results,
          HomeScreen(now: () => DateTime(2027, 3, 1)),
          locale: locale,
        ),
      );
      await tester.pumpAndSettle();
      final cut = [
        for (final p in tester.renderObjectList<RenderParagraph>(
          find.byType(RichText),
        ))
          if (p.didExceedMaxLines) p.text.toPlainText(),
      ];
      expect(cut, isEmpty);
    });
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
    await tester.pumpWidget(VnxInformaticsApp(results: results, tv: true));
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
    await tester.pumpWidget(VnxInformaticsApp(results: results, tv: true));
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

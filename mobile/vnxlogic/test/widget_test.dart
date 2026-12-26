import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnxlogic/device.dart';
import 'package:vnxlogic/logic/bank.dart';
import 'package:vnxlogic/logic/questions.dart';
import 'package:vnxlogic/logic/session.dart';
import 'package:vnxlogic/logic/textbook.dart';
import 'package:vnxlogic/main.dart';
import 'package:vnxlogic/results.dart';
import 'package:vnxlogic/results_scope.dart';
import 'package:vnxlogic/screens/home_screen.dart';
import 'package:vnxlogic/screens/lesson_screen.dart';
import 'package:vnxlogic/screens/test_screen.dart';
import 'package:vnxlogic/screens/textbook_screen.dart';
import 'package:vnxlogic/theme.dart';
import 'package:vnxlogic/widgets/question_view.dart';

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
  for (var i = 0; i < testLength; i++) {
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
  testWidgets('a perfect test gives 100, the top level and a new best', (
    tester,
  ) async {
    _still(tester);
    final results = await _results();
    await tester.pumpWidget(VnxLogicApp(results: results));
    await tester.pumpAndSettle();
    expect(find.text('Logic built on four laws'), findsOneWidget);
    expect(find.text('Not taken yet'), findsOneWidget);

    await tester.tap(find.byKey(const Key('take-test')));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 20'), findsOneWidget);

    await _answerAll(tester, right: true);
    expect(find.text('Your result'), findsOneWidget);
    expect(find.byKey(const Key('level')), findsOneWidget);
    expect(find.text('Logic master'), findsOneWidget);
    expect(find.textContaining('20 of 20 correct'), findsOneWidget);
    expect(find.textContaining('New best'), findsOneWidget);
    expect(results.best, 100);
    expect(results.testsTaken, 1);

    // Разбор раскрывается и показывает объяснение.
    final first = find.textContaining(RegExp(r'^1\. '));
    await tester.ensureVisible(first);
    await tester.tap(first);
    await tester.pumpAndSettle();
    expect(find.byType(QuestionView), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('home')));
    await tester.tap(find.byKey(const Key('home')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('best-score')), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
  });

  testWidgets('all answers wrong gives 0 and Beginner', (tester) async {
    _still(tester);
    final results = await _results({'best': 64});
    await tester.pumpWidget(VnxLogicApp(results: results));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('take-test')));
    await tester.pumpAndSettle();
    await _answerAll(tester, right: false);
    expect(find.text('Beginner'), findsOneWidget);
    expect(find.textContaining('New best'), findsNothing);
    expect(results.best, 64, reason: 'a worse result keeps the record');
    expect(results.history, [0]);
  });

  testWidgets(
    'the clock stops while the explanation is open; time up ends the test',
    (tester) async {
      _still(tester);
      final results = await _results();
      final session = TestSession.random(Random(1));
      await tester.pumpWidget(
        _app(
          results,
          TestScreen(session: session, limit: const Duration(seconds: 3)),
        ),
      );
      await tester.pumpAndSettle();
      final q = _current(tester);
      await tester.ensureVisible(find.byKey(Key('option-${q.answer}')));
      await tester.tap(find.byKey(Key('option-${q.answer}')));
      await tester.pump(const Duration(milliseconds: 400));
      // Читать разбор можно сколько угодно: время стоит.
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      expect(find.text('Time is up'), findsNothing);
      expect(find.text(q.explanation.en), findsOneWidget);
      await tester.ensureVisible(find.byKey(const Key('next')));
      await tester.tap(find.byKey(const Key('next')));
      await tester.pump(const Duration(milliseconds: 400));
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      await tester.pumpAndSettle();
      expect(find.text('Time is up'), findsOneWidget);
      expect(session.correctCount, 1);
      expect(session.answers.where((a) => a != null).length, 1);
      expect(results.testsTaken, 1);
    },
  );

  testWidgets('leaving the test asks first and saves nothing', (tester) async {
    _still(tester);
    final results = await _results();
    await tester.pumpWidget(VnxLogicApp(results: results));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('take-test')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('back')));
    await tester.pumpAndSettle();
    expect(find.text('Leave the test?'), findsOneWidget);
    await tester.tap(find.byKey(const Key('stay')));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 20'), findsOneWidget);
    await tester.tap(find.byKey(const Key('back')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('leave')));
    await tester.pumpAndSettle();
    expect(find.text('Logic built on four laws'), findsOneWidget);
    expect(results.testsTaken, 0);
  });

  testWidgets('practice shows the explanation and remembers solved questions', (
    tester,
  ) async {
    _still(tester);
    final results = await _results();
    await tester.pumpWidget(VnxLogicApp(results: results));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('training')));
    await tester.pumpAndSettle();
    expect(find.text('Knights and knaves'), findsOneWidget);
    expect(find.text('Law of identity'), findsOneWidget);
    expect(
      find.text('Author’s questions'),
      findsNothing,
      reason: 'hidden until it has questions',
    );
    await tester.ensureVisible(find.byKey(const Key('category-knights')));
    await tester.tap(find.byKey(const Key('category-knights')));
    await tester.pumpAndSettle();
    // Сначала урок, потом задачи.
    expect(find.byKey(const Key('law')), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('to-practice')));
    await tester.tap(find.byKey(const Key('to-practice')));
    await tester.pumpAndSettle();

    // Неверно: разбор не выдаётся сразу, можно посмотреть ответ.
    var q = _current(tester);
    final wrong = (q.answer + 1) % q.options.length;
    await tester.tap(find.byKey(Key('option-$wrong')));
    await tester.pumpAndSettle();
    expect(find.text('Incorrect'), findsOneWidget);
    expect(find.text(q.explanation.en), findsNothing);
    await tester.ensureVisible(find.byKey(const Key('show-answer')));
    await tester.tap(find.byKey(const Key('show-answer')));
    await tester.pumpAndSettle();
    expect(find.text('Right answer'), findsOneWidget);
    expect(find.text(q.explanation.en), findsOneWidget);
    expect(results.trained(q.id), isFalse, reason: 'the answer was shown');
    await tester.ensureVisible(find.byKey(const Key('next')));
    await tester.tap(find.byKey(const Key('next')));
    await tester.pumpAndSettle();

    q = _current(tester);
    await tester.ensureVisible(find.byKey(Key('option-${q.answer}')));
    await tester.tap(find.byKey(Key('option-${q.answer}')));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    expect(find.text(q.explanation.en), findsOneWidget);
    expect(results.trained(q.id), isTrue);

    // Урок можно открыть снова прямо из задач.
    await tester.tap(find.byKey(const Key('lesson')));
    await tester.pumpAndSettle();
    expect(
      find.text('Knights always tell the truth, knaves always lie'),
      findsOneWidget,
    );
    await tester.ensureVisible(find.byKey(const Key('to-practice')));
    await tester.tap(find.byKey(const Key('to-practice')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('back')));
    await tester.pumpAndSettle();
    expect(
      find.text('1/${byCategory(Category.knights).length}'),
      findsOneWidget,
    );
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
              // Все варианты можно нажать.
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

  testWidgets('the review shows every question with the right answer marked', (
    tester,
  ) async {
    _still(tester);
    _screen(tester, const Size(360, 760));
    final results = await _results();
    for (final q in bank) {
      await tester.pumpWidget(
        _app(
          results,
          Scaffold(
            body: SingleChildScrollView(
              child: QuestionView(
                question: q,
                selected: null,
                reveal: true,
                onSelect: null,
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull, reason: q.id);
    }
  });

  testWidgets('every lesson renders on a small phone in both languages', (
    tester,
  ) async {
    _still(tester);
    _screen(tester, const Size(320, 640));
    final results = await _results();
    for (final locale in const [Locale('en'), Locale('ru'), Locale('tr')]) {
      for (final c in activeCategories) {
        await tester.pumpWidget(
          _app(
            results,
            LessonScreen(key: ValueKey('$c$locale'), category: c),
            locale: locale,
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull, reason: '$c $locale');
        expect(find.byKey(const Key('law')), findsOneWidget);
      }
    }
  });

  testWidgets(
    'every textbook chapter renders on a small phone in both languages',
    (tester) async {
      _still(tester);
      _screen(tester, const Size(320, 640));
      final results = await _results();
      for (final locale in const [Locale('en'), Locale('ru'), Locale('tr')]) {
        for (var i = 0; i < textbook.length; i++) {
          await tester.pumpWidget(
            _app(
              results,
              ChapterScreen(i, key: ValueKey('$i$locale')),
              locale: locale,
            ),
          );
          await tester.pump();
          expect(tester.takeException(), isNull, reason: '$i $locale');
          expect(find.byKey(const Key('chapter-title')), findsOneWidget);
        }
      }
    },
  );

  testWidgets(
    'home opens the textbook; chapters lead on to the end and to practice',
    (tester) async {
      _still(tester);
      _screen(tester, const Size(390, 844));
      final results = await _results();
      await tester.pumpWidget(_app(results, const HomeScreen()));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('textbook')));
      await tester.pumpAndSettle();
      expect(find.byType(TextbookScreen), findsOneWidget);
      await tester.tap(find.byKey(const Key('chapter-0')));
      await tester.pumpAndSettle();
      expect(find.text('What logic is'), findsOneWidget);
      for (var i = 1; i < textbook.length; i++) {
        await tester.ensureVisible(find.byKey(const Key('next-chapter')));
        await tester.tap(find.byKey(const Key('next-chapter')));
        await tester.pumpAndSettle();
        expect(
          find.text('Chapter ${i + 1} of ${textbook.length}'),
          findsOneWidget,
        );
      }
      expect(find.text('Seven rules of the syllogism'), findsWidgets);
      await tester.ensureVisible(find.byKey(const Key('chapter-practice')));
      await tester.tap(find.byKey(const Key('chapter-practice')));
      await tester.pumpAndSettle();
      expect(find.byType(LessonScreen), findsOneWidget);
      expect(
        find.text('Seven rules of Aristotle’s syllogistic'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const Key('back')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const Key('to-contents')));
      await tester.tap(find.byKey(const Key('to-contents')));
      await tester.pumpAndSettle();
      expect(find.byType(TextbookScreen), findsOneWidget);
    },
  );

  testWidgets('on a TV the remote starts the test and picks an answer', (
    tester,
  ) async {
    _still(tester);
    Device.isTv = true;
    addTearDown(() => Device.isTv = false);
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final results = await _results();
    await tester.pumpWidget(VnxLogicApp(results: results, tv: true));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 20'), findsOneWidget);
    // Стрелка вниз доходит до вариантов, «ОК» выбирает.
    for (var i = 0; i < 6; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    // Сразу ответ: фокус на «Дальше» (верно) или на «Попробовать ещё раз»;
    // вниз — «Показать ответ», «ОК» — разбор, ещё «ОК» — дальше.
    if (find.text('Correct!').evaluate().isEmpty) {
      expect(find.text('Incorrect'), findsOneWidget);
      if (find.byKey(const Key('try-again')).evaluate().isNotEmpty) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pump();
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.text('Right answer'), findsOneWidget);
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text('Question 2 of 20'), findsOneWidget);
  });

  testWidgets(
    'on a TV: leave the test with Back, then Down + OK opens practice',
    (tester) async {
      _still(tester);
      Device.isTv = true;
      addTearDown(() => Device.isTv = false);
      tester.view.physicalSize = const Size(1920, 1080);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      final results = await _results();
      await tester.pumpWidget(VnxLogicApp(results: results, tv: true));
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.text('Question 1 of 20'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Leave the test?'), findsOneWidget);
      // Окно компактное, а не во весь телевизор.
      expect(
        tester.getSize(find.byKey(const Key('app-dialog'))).width,
        lessThanOrEqualTo(400),
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('take-test')), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.text('Knights and knaves'), findsOneWidget);
    },
  );

  testWidgets(
    'home: textbook, test and practice fit a 16:9 phone without scrolling',
    (tester) async {
      _still(tester);
      for (final size in const [Size(411, 683), Size(393, 779)]) {
        _screen(tester, size);
        final results = await _results({'best': 43});
        await tester.pumpWidget(
          _app(
            results,
            HomeScreen(key: ValueKey(size)),
            locale: const Locale('ru'),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        for (final k in ['textbook', 'take-test', 'training']) {
          final r = tester.getRect(find.byKey(Key(k)));
          expect(
            r.bottom,
            lessThanOrEqualTo(size.height),
            reason: '$k at $size',
          );
        }
      }
    },
  );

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
    expect(find.byKey(const Key('show-answer')), findsOneWidget);
    expect(find.text(q.explanation.en), findsNothing);
    await tester.tap(find.byKey(const Key('try-again')));
    await tester.pumpAndSettle();
    expect(find.text('Incorrect'), findsNothing);
    // Неверный вариант больше не нажимается.
    await tester.tap(find.byKey(Key('option-$wrong')), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.text('Incorrect'), findsNothing);
    await tester.ensureVisible(find.byKey(Key('option-${q.answer}')));
    await tester.tap(find.byKey(Key('option-${q.answer}')));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    expect(find.text(q.explanation.en), findsOneWidget);
    expect(session.answers.first, wrong, reason: 'the first try is scored');
    expect(session.correctCount, 0);
  });

  testWidgets(
    'with one option left there is nothing to guess: only the answer',
    (tester) async {
      _still(tester);
      final results = await _results();
      final q = bank.firstWhere((q) => q.options.length == 2);
      await tester.pumpWidget(
        _app(results, TestScreen(session: TestSession([q]))),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key('option-${1 - q.answer}')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('try-again')), findsNothing);
      await tester.tap(find.byKey(const Key('show-answer')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('right-answer')), findsOneWidget);
      expect(find.text('See the result'), findsOneWidget);
    },
  );
}

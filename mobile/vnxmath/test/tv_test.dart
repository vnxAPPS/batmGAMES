import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnxmath/device.dart';
import 'package:vnxmath/main.dart';
import 'package:vnxmath/progress.dart';
import 'package:vnxmath/progress_scope.dart';
import 'package:vnxmath/puzzles/daily.dart';
import 'package:vnxmath/puzzles/levels.dart';
import 'package:vnxmath/puzzles/model.dart';
import 'package:vnxmath/screens/puzzle_screen.dart';
import 'package:vnxmath/theme.dart';

Future<Progress> _progress([Map<String, Object> initial = const {}]) async {
  SharedPreferences.setMockInitialValues(initial);
  return Progress(await SharedPreferences.getInstance(), levels.length);
}

void _still(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

/// Телевизор 1080p: 1920×1080 пикселей при плотности 2 — это 960×540.
void _tv(WidgetTester tester, {bool overscan = false}) {
  Device.isTv = true;
  addTearDown(() => Device.isTv = false);
  tester.view.physicalSize = const Size(1920, 1080);
  tester.view.devicePixelRatio = 2;
  if (overscan) {
    // Те же 5% от краёв, что добавляет приложение на телевизоре.
    tester.view.padding = const FakeViewPadding(
      left: 96,
      right: 96,
      top: 54,
      bottom: 54,
    );
  }
  addTearDown(tester.view.reset);
}

Future<void> _press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}

/// Фокус сейчас на виджете [f] или внутри него.
bool _focused(WidgetTester tester, Finder f) {
  final ctx = FocusManager.instance.primaryFocus?.context;
  if (ctx == null) return false;
  final target = tester.element(f);
  var found = ctx == target;
  ctx.visitAncestorElements((e) {
    if (e == target) found = true;
    return !found;
  });
  return found;
}

const _digits = [
  LogicalKeyboardKey.digit0,
  LogicalKeyboardKey.digit1,
  LogicalKeyboardKey.digit2,
  LogicalKeyboardKey.digit3,
  LogicalKeyboardKey.digit4,
  LogicalKeyboardKey.digit5,
  LogicalKeyboardKey.digit6,
  LogicalKeyboardKey.digit7,
  LogicalKeyboardKey.digit8,
  LogicalKeyboardKey.digit9,
];

Future<void> _typeKeys(WidgetTester tester, String number) async {
  for (final d in number.split('')) {
    await tester.sendKeyEvent(_digits[int.parse(d)]);
    await tester.pump();
  }
}

/// Сколько мятных рамок фокуса сейчас видно.
int _rings(WidgetTester tester) =>
    tester.widgetList<Container>(find.byType(Container)).where((c) {
      final d = c.foregroundDecoration;
      return d is BoxDecoration &&
          d.border is Border &&
          (d.border! as Border).top.color == Palette.mintLight;
    }).length;

Widget _screen(Progress progress, int level) => ProgressScope(
  progress: progress,
  child: MaterialApp(
    theme: buildTheme(),
    shortcuts: VnxMathApp.shortcuts,
    home: PuzzleScreen(key: ValueKey(level), level: level),
  ),
);

void main() {
  testWidgets('телевизор: от «Играть» до второго уровня одним пультом', (
    tester,
  ) async {
    _still(tester);
    _tv(tester, overscan: true);
    final progress = await _progress();
    await tester.pumpWidget(VnxMathApp(progress: progress, tv: true));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // Первой выбрана загадка дня; стрелка вниз — «Играть», «ОК» его нажимает.
    expect(_focused(tester, find.byKey(const Key('daily'))), isTrue);
    await _press(tester, LogicalKeyboardKey.arrowDown);
    expect(_focused(tester, find.byKey(const Key('play'))), isTrue);
    await _press(tester, LogicalKeyboardKey.select);
    expect(find.text('Level 1'), findsOneWidget);
    expect(_focused(tester, find.byKey(const Key('key-1'))), isTrue);
    // Рамка видна сразу, ещё до первой стрелки: на телевизоре касаний нет.
    expect(_rings(tester), 1);

    // Цифры пульта вводят ответ сразу.
    await _typeKeys(tester, '10');
    expect(find.text('10'), findsWidgets);

    // Стрелками до кнопки «Проверить»: вниз к ⌫, вправо через 0.
    for (var i = 0; i < 3; i++) {
      await _press(tester, LogicalKeyboardKey.arrowDown);
    }
    expect(_focused(tester, find.byKey(const Key('key-⌫'))), isTrue);
    await _press(tester, LogicalKeyboardKey.arrowRight);
    await _press(tester, LogicalKeyboardKey.arrowRight);
    expect(_focused(tester, find.byKey(const Key('check'))), isTrue);
    await _press(tester, LogicalKeyboardKey.select);
    expect(find.text('Correct!'), findsOneWidget);
    expect(progress.isSolved(0), isTrue);

    // Фокус сам переходит на «Дальше».
    expect(_focused(tester, find.byKey(const Key('next'))), isTrue);
    await _press(tester, LogicalKeyboardKey.select);
    expect(find.text('Level 2'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('телевизор: «Назад» с клавиатуры удаляет цифру', (tester) async {
    _still(tester);
    _tv(tester);
    await tester.pumpWidget(_screen(await _progress(), 0));
    await tester.pumpAndSettle();
    await _typeKeys(tester, '12');
    await _press(tester, LogicalKeyboardKey.backspace);
    expect(find.text('1'), findsWidgets);
    expect(find.text('12'), findsNothing);
  });

  testWidgets('телевизор: список уровней открывается на текущем уровне', (
    tester,
  ) async {
    _still(tester);
    _tv(tester, overscan: true);
    final progress = await _progress({
      'solved': ['0', '1', '2'],
    });
    await tester.pumpWidget(VnxMathApp(progress: progress, tv: true));
    await tester.pumpAndSettle();
    // Загадка дня → «Продолжить» → «Уровни».
    await _press(tester, LogicalKeyboardKey.arrowDown);
    await _press(tester, LogicalKeyboardKey.arrowDown);
    expect(_focused(tester, find.byKey(const Key('levels'))), isTrue);
    await _press(tester, LogicalKeyboardKey.select);
    expect(find.text('Levels'), findsOneWidget);
    // Текущий — четвёртый уровень (первые три решены).
    final ctx = FocusManager.instance.primaryFocus?.context;
    expect(ctx, isNotNull);
    expect(
      find.descendant(
        of: find.byElementPredicate((e) => e == ctx),
        matching: find.text('4'),
      ),
      findsOneWidget,
    );
  });

  // Каждый уровень на телевизоре: и задача, и карточка «Верно!» помещаются в
  // горизонтальный экран с отступами от краёв.
  testWidgets('телевизор: все уровни и их объяснения помещаются', (
    tester,
  ) async {
    _still(tester);
    _tv(tester, overscan: true);
    final progress = await _progress();
    for (var i = 0; i < levels.length; i++) {
      await tester.pumpWidget(_screen(progress, i));
      await tester.pump();
      expect(tester.takeException(), isNull, reason: 'уровень ${i + 1}');
      expect(
        find.text(levels[i].task.en),
        findsOneWidget,
        reason: 'уровень ${i + 1}: задание',
      );
      await _typeKeys(tester, '${levels[i].answer}');
      await tester.tap(find.byKey(const Key('check')));
      await tester.pump(const Duration(seconds: 1));
      expect(
        tester.takeException(),
        isNull,
        reason: 'уровень ${i + 1}, «Верно!»',
      );
      expect(
        find.text(levels[i].explanation.en),
        findsOneWidget,
        reason: 'уровень ${i + 1}: объяснение',
      );
    }
  });

  testWidgets('телевизор: загадки дня и их объяснения помещаются', (
    tester,
  ) async {
    _still(tester);
    _tv(tester, overscan: true);
    final progress = await _progress();
    for (var d = 1; d <= 40; d++) {
      final p = Daily.puzzleFor(d);
      await tester.pumpWidget(
        ProgressScope(
          progress: progress,
          child: MaterialApp(
            theme: buildTheme(),
            home: PuzzleScreen.daily(key: ValueKey(d), day: d),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull, reason: 'день $d');
      await _typeKeys(tester, '${p.answer}');
      await tester.tap(find.byKey(const Key('check')));
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull, reason: 'день $d, «Верно!»');
      expect(find.text(p.explanation.en), findsOneWidget, reason: 'день $d');
    }
  });

  for (final size in const [Size(320, 640), Size(430, 932)]) {
    testWidgets(
      'телефон ${size.width}×${size.height}: карточка «Верно!» помещается '
      'и у фигур показывает решение',
      (tester) async {
        _still(tester);
        tester.view.physicalSize = size * 3;
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        final progress = await _progress();
        final shapes = levels.indexWhere(
          (p) => p is ShapesPuzzle && p.answer == 12,
        );
        expect(shapes, isNonNegative);
        await tester.pumpWidget(_screen(progress, shapes));
        await tester.pump();
        await _typeKeys(tester, '12');
        await tester.tap(find.byKey(const Key('check')));
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull);
        expect(find.text('Solution: ■ = 4, ▲ = 3'), findsOneWidget);
      },
    );
  }

  testWidgets('телевизор: загадка дня открывается «ОК», после неё — «Играть»', (
    tester,
  ) async {
    _still(tester);
    _tv(tester, overscan: true);
    final progress = await _progress();
    await tester.pumpWidget(VnxMathApp(progress: progress, tv: true));
    await tester.pumpAndSettle();
    await _press(tester, LogicalKeyboardKey.select);
    expect(find.textContaining('Riddle of the day #'), findsOneWidget);
    expect(tester.takeException(), isNull);
    // «Назад» пульта — системный возврат.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Play'), findsOneWidget);

    // Загадка уже пройдена сегодня — с пульта первым выбрано «Играть».
    final day = Daily.dayNumber(DateTime.now());
    await progress.recordDaily(day, right: true);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(VnxMathApp(progress: progress, tv: true));
    await tester.pumpAndSettle();
    expect(_focused(tester, find.byKey(const Key('play'))), isTrue);
  });
}

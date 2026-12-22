import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnxmath/language.dart';
import 'package:vnxmath/main.dart';
import 'package:vnxmath/progress.dart';
import 'package:vnxmath/puzzles/levels.dart';

void _still(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

void main() {
  test('system language: Russian → Russian, else English (Turkish later)', () {
    expect(AppLanguage.systemCode(const [Locale('ru', 'RU')]), 'ru');
    // Турецкого в vnxMATH пока нет — английский.
    expect(AppLanguage.systemCode(const [Locale('tr', 'TR')]), 'en');
    expect(AppLanguage.systemCode(const [Locale('de'), Locale('ru')]), 'ru');
    expect(AppLanguage.systemCode(const [Locale('de', 'DE')]), 'en');
    expect(AppLanguage.systemCode(const []), 'en');
  });

  testWidgets('the language is chosen in Settings, applies at once and is '
      'remembered; «System» goes back to the system language', (tester) async {
    _still(tester);
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final language = AppLanguage(prefs);
    await tester.pumpWidget(
      VnxMathApp(progress: Progress(prefs, levels.length), language: language),
    );
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsNothing);
    await tester.tap(find.byKey(const Key('settings')));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('System — English'), findsOneWidget);

    expect(find.byKey(const Key('lang-tr')), findsNothing);
    // Язык — отдельный пункт настроек со значком глобуса; языки названы
    // на них самих.
    expect(find.text('Language'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('language')));
    await tester.tap(find.byKey(const Key('language')));
    await tester.pumpAndSettle();
    expect(find.text('Русский'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('lang-ru')));
    await tester.tap(find.byKey(const Key('lang-ru')));
    await tester.pumpAndSettle();
    // Сразу по-русски, но дорога назад видна: «Язык · Language».
    expect(
      find.text('Язык · Language'),
      findsOneWidget,
      reason: 'switched at once',
    );
    expect(AppLanguage(prefs).code, 'ru', reason: 'remembered');
    await tester.tap(find.byKey(const Key('back')));
    await tester.pumpAndSettle();
    expect(find.text('Настройки'), findsOneWidget);

    await tester.tap(find.byKey(const Key('language')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('lang-system')));
    await tester.tap(find.byKey(const Key('lang-system')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('back')));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    expect(AppLanguage(prefs).code, isNull);
    expect(tester.takeException(), isNull);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnxinformatics/connect/web_join_screen.dart';
import 'package:vnxinformatics/theme.dart';

Widget _app(Widget home, {Locale locale = const Locale('en')}) => MaterialApp(
  theme: buildTheme(),
  locale: locale,
  supportedLocales: const [Locale('en'), Locale('ru'), Locale('tr')],
  localizationsDelegates: GlobalMaterialLocalizations.delegates,
  home: home,
);

void _still(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

void main() {
  test(
    'the address from the TV screen: home network only, 55555 by default',
    () {
      expect(parseWebScreenAddress('192.168.31.213:55555'), (
        ip: '192.168.31.213',
        port: 55555,
      ));
      expect(parseWebScreenAddress(' HTTP://10.0.0.7:44444/ '), (
        ip: '10.0.0.7',
        port: 44444,
      ));
      expect(parseWebScreenAddress('172.20.1.2'), (
        ip: '172.20.1.2',
        port: 55555,
      ));
      expect(
        parseWebScreenAddress('8.8.8.8:55555'),
        isNull,
        reason: 'internet',
      );
      expect(parseWebScreenAddress('192.168.1.300'), isNull);
      expect(parseWebScreenAddress('192.168.'), isNull);
      expect(parseWebScreenAddress('example.com'), isNull);
    },
  );

  testWidgets('a phone in the browser opens the controller from the TV', (
    tester,
  ) async {
    _still(tester);
    SharedPreferences.setMockInitialValues({});
    final opened = <String>[];
    await tester.pumpWidget(
      _app(
        WebJoinScreen(
          openLink: (url) async {
            opened.add(url);
            return true;
          },
        ),
      ),
    );
    expect(find.textContaining('iPhone or Android'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('web-join-address')),
      '192.168.',
    );
    await tester.tap(find.byKey(const Key('web-join-connect')));
    await tester.pump();
    expect(find.textContaining('192.168.31.213:55555'), findsWidgets);
    expect(opened, isEmpty);
    await tester.enterText(
      find.byKey(const Key('web-join-address')),
      '192.168.31.213',
    );
    await tester.tap(find.byKey(const Key('web-join-connect')));
    await tester.pump();
    expect(opened, ['http://192.168.31.213:55555/']);
    expect(
      tester.widget<Text>(find.byKey(const Key('web-join-status'))).data,
      contains('Opening the controller'),
    );
  });

  testWidgets('the browser remembers the last game: back in one tap', (
    tester,
  ) async {
    _still(tester);
    SharedPreferences.setMockInitialValues({
      'connect-last': '192.168.31.213:55555',
    });
    final opened = <String>[];
    await tester.pumpWidget(
      _app(
        WebJoinScreen(
          openLink: (url) async {
            opened.add(url);
            return true;
          },
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('Back to the last game'), findsOneWidget);
    await tester.tap(find.byKey(const Key('web-join-last')));
    await tester.pump();
    expect(opened, ['http://192.168.31.213:55555/']);
  });

  for (final locale in const [Locale('ru'), Locale('tr')]) {
    testWidgets(
      'the join screen fits a small phone in ${locale.languageCode}',
      (tester) async {
        _still(tester);
        tester.view.physicalSize = const Size(320, 640) * 3;
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_app(const WebJoinScreen(), locale: locale));
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );
  }
}

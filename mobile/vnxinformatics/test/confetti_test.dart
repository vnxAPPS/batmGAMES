import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vnxinformatics/logic/session.dart';
import 'package:vnxinformatics/screens/result_screen.dart';
import 'package:vnxinformatics/theme.dart';
import 'package:vnxinformatics/widgets/confetti.dart';

Widget _app(Widget home) => MaterialApp(
  theme: buildTheme(),
  locale: const Locale('ru'),
  supportedLocales: const [Locale('en'), Locale('ru'), Locale('tr')],
  localizationsDelegates: GlobalMaterialLocalizations.delegates,
  home: home,
);

void main() {
  testWidgets('a new best fires confetti over the result, and it settles', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _app(
        ResultScreen(session: TestSession.random(Mode.mixed), newBest: true),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    ConfettiPainter painter() =>
        tester.widget<CustomPaint>(find.byKey(const Key('confetti'))).painter!
            as ConfettiPainter;
    expect(painter().active, isTrue, reason: 'confetti is flying');
    expect(painter().count, 110);
    expect(tester.takeException(), isNull);
    await tester.pump(Confetti.duration);
    await tester.pump();
    expect(painter().active, isFalse, reason: 'and then it is gone');
  });

  testWidgets('no confetti when the system asks for less motion', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    var trigger = 0;
    late StateSetter set;
    await tester.pumpWidget(
      _app(
        StatefulBuilder(
          builder: (context, setState) {
            set = setState;
            return Confetti(trigger: trigger, child: const SizedBox.expand());
          },
        ),
      ),
    );
    set(() => trigger++);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    final p =
        tester.widget<CustomPaint>(find.byKey(const Key('confetti'))).painter!
            as ConfettiPainter;
    expect(p.active, isFalse);
  });
}

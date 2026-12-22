import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vnx_connect/vnx_connect.dart';

TextStyle _font(double size, int weight, {Color color = Colors.white}) =>
    TextStyle(fontSize: size, color: color);

const _look = PartyLook(
  font: _font,
  accent: Color(0xFFA98BFF),
  accentLight: Color(0xFFD9CCFF),
  text: Colors.white,
  textDim: Colors.grey,
  gain: Color(0xFF3BE08C),
);

Widget _host(Widget child) => MaterialApp(
  home: MediaQuery(
    data: const MediaQueryData(disableAnimations: true),
    child: Scaffold(
      body: Center(child: SizedBox(width: 420, child: child)),
    ),
  ),
);

void main() {
  test('the screen address splits so the last number stands out', () {
    final p = splitAddress('http://192.168.31.211:55555/')!;
    expect(p.scheme, 'http://');
    expect(p.head, '192.168.31.');
    expect(p.last, '211');
    expect(p.port, ':55555');
    expect(splitAddress('10.0.0.7')!.last, '7');
    expect(splitAddress('http://tv.local:55555'), isNull);
  });

  testWidgets('the last number of the address is boxed', (tester) async {
    await tester.pumpWidget(
      _host(
        const PartyAddress(url: 'http://192.168.31.211:55555/', look: _look),
      ),
    );
    final box = find.byKey(const Key('url-last'));
    expect(box, findsOneWidget);
    expect(
      find.descendant(of: box, matching: find.text('211')),
      findsOneWidget,
    );
    expect(find.text('192.168.31.'), findsOneWidget);
    expect(find.text(':55555'), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(PartyAddress)),
      matchesSemantics(label: 'http://192.168.31.211:55555'),
    );
  });

  testWidgets('medals go by total score; ties share; zeros get none', (
    tester,
  ) async {
    final room = PartyRoom();
    final anya = room.join('Аня')!;
    final borya = room.join('Боря')!;
    final vika = room.join('Вика')!;
    final gosha = room.join('Гоша')!;
    final dana = room.join('Дана')!;
    await tester.pumpWidget(
      _host(
        PartyGlow(
          look: _look,
          child: PartyLeaderboard(room: room, look: _look),
        ),
      ),
    );
    expect(find.byKey(const Key('medal')), findsNothing, reason: 'all zero');
    anya.score = 3;
    borya.score = 7;
    vika.score = 3;
    gosha.score = 1;
    await tester.pumpWidget(
      _host(
        PartyGlow(
          look: _look,
          child: PartyLeaderboard(
            room: room,
            look: _look,
            points: {borya.id: 3},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // Боря 7 — золото; Аня и Вика по 3 — обе серебро; Гоша — 4-е место.
    expect(find.byKey(const Key('medal')), findsNWidgets(3));
    expect(PartyLeaderboard.order(room), [borya, anya, vika, gosha, dana]);
    final name = tester.widget<Text>(find.text('Боря'));
    expect(name.style!.color, Medal.gold);
    expect(name.style!.fontSize, 20, reason: 'the leader reads bigger');
    expect(find.text('+3'), findsOneWidget);
    expect(find.text('4.'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Боря')).dy,
      lessThan(tester.getTopLeft(find.text('Аня')).dy),
    );
    expect(Medal.of(4), isNull);
  });
}

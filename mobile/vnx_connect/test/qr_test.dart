import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr/qr.dart';
import 'package:vnx_connect/vnx_connect.dart';

void main() {
  test('the address fits a small QR code that a camera reads from a TV', () {
    final code = QrCode(
      payload: QrPayload.fromString('http://192.168.100.200:8099/'),
      errorCorrectLevel: QrErrorCorrectLevel.medium,
    );
    expect(code.typeNumber, lessThanOrEqualTo(3));
  });

  testWidgets('QrView paints', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: QrView(data: 'http://192.168.1.5:55555/')),
      ),
    );
    expect(find.byType(QrView), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('the address goes uppercase for a smaller, bolder code', () {
    const url = 'http://192.168.31.213:55555/';
    expect(qrAddress(url), 'HTTP://192.168.31.213:55555/');
    expect(QrView(data: qrAddress(url)).modules, 25);
    expect(QrView(data: url).modules, 29, reason: 'lowercase needs byte mode');
    // Что не помещается в режим «буквы-цифры», оставляем как есть.
    expect(qrAddress('http://tv.local/?a=b'), 'http://tv.local/?a=b');
  });
}

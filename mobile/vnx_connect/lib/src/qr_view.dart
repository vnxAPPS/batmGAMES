import 'package:flutter/widgets.dart';
import 'package:qr/qr.dart';

/// QR-код адреса игры: тёмные модули на белом с тихой зоной в 4 модуля,
/// чтобы камера телефона уверенно читала его с экрана телевизора.
class QrView extends StatelessWidget {
  QrView({super.key, required this.data, this.size = 220})
    : _image = QrImage(
        QrCode(
          payload: QrPayload.fromString(data),
          errorCorrectLevel: QrErrorCorrectLevel.medium,
        ),
      );

  final String data;
  final double size;
  final QrImage _image;

  @override
  Widget build(BuildContext context) => Semantics(
    label: data,
    image: true,
    child: CustomPaint(size: Size.square(size), painter: _QrPainter(_image)),
  );
}

class _QrPainter extends CustomPainter {
  _QrPainter(this.image);

  final QrImage image;

  @override
  void paint(Canvas canvas, Size size) {
    final n = image.moduleCount + 8;
    final cell = size.width / n;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(cell * 2)),
      Paint()..color = const Color(0xFFFFFFFF),
    );
    final dark = Paint()..color = const Color(0xFF050A1C);
    for (var r = 0; r < image.moduleCount; r++) {
      for (var c = 0; c < image.moduleCount; c++) {
        if (image.isDark(r, c)) {
          // Чуть шире клетки, чтобы между модулями не было щелей.
          canvas.drawRect(
            Rect.fromLTWH(
              (c + 4) * cell,
              (r + 4) * cell,
              cell + 0.5,
              cell + 0.5,
            ),
            dark,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter old) => old.image != image;
}

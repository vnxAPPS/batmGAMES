import 'package:flutter/widgets.dart';
import 'package:qr/qr.dart';

/// Адрес для QR-кода: заглавными буквами. Тогда код получается в режиме
/// «буквы-цифры» и меньше по сетке (25×25 вместо 29×29 для
/// `http://192.168.31.213:55555/`), а значит, квадратики крупнее и камера
/// читает его даже с тусклого проектора. Схема и IP-адрес от регистра не
/// зависят, браузеры открывают такой адрес так же.
String qrAddress(String url) {
  final upper = url.toUpperCase();
  return RegExp(r'^[0-9A-Z $%*+\-./:]*$').hasMatch(upper) ? upper : url;
}

/// QR-код адреса игры: чисто чёрные модули на чисто белом с тихой зоной в 4
/// модуля — максимальный контраст для телевизора и проектора.
class QrView extends StatelessWidget {
  QrView({super.key, required this.data, this.size = 220})
    : _image = QrImage(
        QrCode(
          payload: QrPayload.fromString(data),
          errorCorrectLevel: QrErrorCorrectLevel.medium,
        ),
      );

  /// Сколько модулей по стороне (без тихой зоны).
  int get modules => _image.moduleCount;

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
    // Все тёмные модули одной фигурой и без сглаживания: чёткие края и
    // никаких светлых щелей между соседними клетками.
    final path = Path();
    for (var r = 0; r < image.moduleCount; r++) {
      for (var c = 0; c < image.moduleCount; c++) {
        if (image.isDark(r, c)) {
          path.addRect(
            Rect.fromLTWH((c + 4) * cell, (r + 4) * cell, cell, cell),
          );
        }
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFF000000)
        ..isAntiAlias = false,
    );
  }

  @override
  bool shouldRepaint(_QrPainter old) => old.image != image;
}

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../logic/figures.dart';
import '../theme.dart';

/// Клетка с фигурами: от одной до пяти одинаковых фигур, повёрнутых и
/// закрашенных по правилу.
class FigureView extends StatelessWidget {
  const FigureView(this.figure, {super.key, this.color = Palette.accentLight});

  final Figure figure;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: FigurePainter(figure, color),
    child: const SizedBox.expand(),
  );
}

class FigurePainter extends CustomPainter {
  FigurePainter(this.figure, this.color);

  final Figure figure;
  final Color color;

  /// Где стоят копии фигуры в единичной клетке и какого они размера.
  static (List<Offset>, double) layout(int count) => switch (count) {
    1 => (const [Offset(0.5, 0.5)], 0.62),
    2 => (const [Offset(0.29, 0.5), Offset(0.71, 0.5)], 0.38),
    3 => (
      const [Offset(0.5, 0.28), Offset(0.27, 0.7), Offset(0.73, 0.7)],
      0.36,
    ),
    4 => (
      const [
        Offset(0.29, 0.29),
        Offset(0.71, 0.29),
        Offset(0.29, 0.71),
        Offset(0.71, 0.71),
      ],
      0.34,
    ),
    _ => (
      const [
        Offset(0.25, 0.25),
        Offset(0.75, 0.25),
        Offset(0.5, 0.5),
        Offset(0.25, 0.75),
        Offset(0.75, 0.75),
      ],
      0.3,
    ),
  };

  /// Контур фигуры размером ~1×1 с центром в нуле; «верх» — минус y.
  static Path shapePath(Shape s) {
    switch (s) {
      case Shape.circle:
        return Path()
          ..addOval(Rect.fromCircle(center: Offset.zero, radius: 0.5));
      case Shape.square:
        return Path()..addRect(
          Rect.fromCenter(center: Offset.zero, width: 0.84, height: 0.84),
        );
      case Shape.triangle:
        return Path()
          ..moveTo(0, -0.5)
          ..lineTo(0.5, 0.4)
          ..lineTo(-0.5, 0.4)
          ..close();
      case Shape.star:
        final p = Path();
        for (var i = 0; i < 10; i++) {
          final r = i.isEven ? 0.52 : 0.22;
          final a = -math.pi / 2 + i * math.pi / 5;
          final pt = Offset(math.cos(a) * r, math.sin(a) * r + 0.04);
          i == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
        }
        return p..close();
      case Shape.hexagon:
        final p = Path();
        for (var i = 0; i < 6; i++) {
          final a = i * math.pi / 3;
          final pt = Offset(math.cos(a) * 0.5, math.sin(a) * 0.5);
          i == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
        }
        return p..close();
      case Shape.arrow:
        return Path()
          ..moveTo(0, -0.52)
          ..lineTo(0.42, -0.06)
          ..lineTo(0.16, -0.06)
          ..lineTo(0.16, 0.5)
          ..lineTo(-0.16, 0.5)
          ..lineTo(-0.16, -0.06)
          ..lineTo(-0.42, -0.06)
          ..close();
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final side = size.shortestSide;
    final origin = Offset((size.width - side) / 2, (size.height - side) / 2);
    final (spots, scale) = layout(figure.count.clamp(1, 5));
    final unit = shapePath(figure.shape);
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = math.max(1.6, side * 0.028);
    final fill = Paint()..color = color;
    for (final spot in spots) {
      final s = side * scale;
      canvas.save();
      canvas.translate(origin.dx + spot.dx * side, origin.dy + spot.dy * side);
      canvas.rotate(figure.turn * math.pi / 4);
      canvas.scale(s);
      final path = unit;
      stroke.strokeWidth = math.max(1.6, side * 0.028) / s;
      switch (figure.fill) {
        case Fill.full:
          canvas.drawPath(path, fill);
        case Fill.half:
          canvas.save();
          canvas.clipRect(const Rect.fromLTRB(-1, -1, 0, 1));
          canvas.drawPath(path, fill);
          canvas.restore();
          canvas.drawPath(path, stroke);
        case Fill.empty:
          canvas.drawPath(path, stroke);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(FigurePainter old) =>
      old.figure.look != figure.look || old.color != color;
}

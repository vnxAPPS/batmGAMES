import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme.dart';

/// Залп конфетти поверх содержимого: две «хлопушки» из нижних углов,
/// бумажки взлетают, кружатся и плавно оседают. Поощрение за решённую
/// задачу. Не мешает нажатиям и не играет, если в системе включено
/// «Уменьшить движение».
class Confetti extends StatefulWidget {
  const Confetti({
    super.key,
    required this.child,
    this.fireOnStart = false,
    this.trigger = 0,
    this.count = 90,
  });

  final Widget child;

  /// Залп сразу при показе (экран результата, победитель).
  final bool fireOnStart;

  /// Каждое изменение числа — новый залп (верный ответ).
  final int trigger;

  /// Сколько бумажек в залпе.
  final int count;

  static const duration = Duration(milliseconds: 2600);

  @override
  State<Confetti> createState() => _ConfettiState();
}

class _ConfettiState extends State<Confetti>
    with SingleTickerProviderStateMixin {
  late final AnimationController _t = AnimationController(
    vsync: this,
    duration: Confetti.duration,
  );
  List<_Piece> _pieces = const [];
  final _random = math.Random();

  @override
  void initState() {
    super.initState();
    if (widget.fireOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _fire());
    }
  }

  @override
  void didUpdateWidget(Confetti old) {
    super.didUpdateWidget(old);
    if (widget.trigger != old.trigger) _fire();
  }

  void _fire() {
    if (!mounted || MediaQuery.of(context).disableAnimations) return;
    _pieces = [
      for (var i = 0; i < widget.count; i++) _Piece.random(_random, i.isEven),
    ];
    _t.forward(from: 0);
  }

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      widget.child,
      Positioned.fill(
        child: IgnorePointer(
          child: AnimatedBuilder(
            animation: _t,
            builder: (context, _) => CustomPaint(
              key: const Key('confetti'),
              painter: ConfettiPainter(_pieces, _t.value, _t.isAnimating),
            ),
          ),
        ),
      ),
    ],
  );
}

const _colors = [
  Palette.accent,
  Palette.accent2,
  Palette.mint,
  Palette.amber,
  Palette.pink,
  Palette.accentLight,
];

/// Одна бумажка: откуда и как быстро вылетела, какого цвета и формы.
class _Piece {
  _Piece({
    required this.left,
    required this.angle,
    required this.speed,
    required this.size,
    required this.color,
    required this.shape,
    required this.spin,
    required this.flutter,
    required this.phase,
  });

  factory _Piece.random(math.Random r, bool left) => _Piece(
    left: left,
    angle: (58 + r.nextDouble() * 26) * math.pi / 180,
    speed: 0.95 + r.nextDouble() * 0.6,
    size: 5 + r.nextDouble() * 6,
    color: _colors[r.nextInt(_colors.length)],
    shape: r.nextInt(3),
    spin: (r.nextDouble() - 0.5) * 14,
    flutter: 6 + r.nextDouble() * 10,
    phase: r.nextDouble() * math.pi * 2,
  );

  final bool left;

  /// Угол вылета от горизонта, внутрь экрана.
  final double angle;

  /// Скорость вылета в высотах экрана в секунду.
  final double speed;
  final double size;
  final Color color;

  /// 0 — прямоугольник, 1 — кружок, 2 — ленточка.
  final int shape;
  final double spin;
  final double flutter;
  final double phase;
}

/// Рисует залп в момент [t] (0…1). [active] — залп ещё летит.
class ConfettiPainter extends CustomPainter {
  ConfettiPainter(this._pieces, this.t, this.active);

  final List<_Piece> _pieces;
  final double t;
  final bool active;

  /// Сколько бумажек в залпе.
  int get count => _pieces.length;

  // Сопротивление воздуха и сила тяжести (в высотах экрана за с²).
  static const _drag = 1.7;
  static const _gravity = 1.1;

  @override
  void paint(Canvas canvas, Size size) {
    if (!active || _pieces.isEmpty) return;
    final s = t * Confetti.duration.inMilliseconds / 1000;
    final h = size.height;
    final fade = t < 0.72 ? 1.0 : (1 - t) / 0.28;
    final decay = (1 - math.exp(-_drag * s)) / _drag;
    final paint = Paint();
    for (final p in _pieces) {
      final v = p.speed * h;
      final vx = math.cos(p.angle) * v * (p.left ? 1 : -1);
      final vy = -math.sin(p.angle) * v;
      // Скорость с сопротивлением: v(t) = g/k + (v0 − g/k)·e^(−kt).
      final g = _gravity * h;
      final x = (p.left ? 0.0 : size.width) + vx * decay;
      final y = h + g / _drag * s + (vy - g / _drag) * decay;
      paint.color = p.color.withValues(alpha: fade.clamp(0, 1));
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(p.spin * s);
      // Бумажка переворачивается в воздухе: сжимается по одной оси.
      final flip = math.cos(p.phase + p.flutter * s);
      canvas.scale(1, flip.abs() < 0.15 ? 0.15 : flip.abs());
      switch (p.shape) {
        case 0:
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(
                center: Offset.zero,
                width: p.size,
                height: p.size * 0.6,
              ),
              const Radius.circular(1.5),
            ),
            paint,
          );
        case 1:
          canvas.drawCircle(Offset.zero, p.size * 0.4, paint);
        default:
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(
                center: Offset.zero,
                width: p.size * 1.8,
                height: p.size * 0.35,
              ),
              const Radius.circular(2),
            ),
            paint,
          );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(ConfettiPainter old) =>
      old.t != t || old._pieces != _pieces || old.active != active;
}

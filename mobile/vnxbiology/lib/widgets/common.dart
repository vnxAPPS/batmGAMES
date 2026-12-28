import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import '../device.dart';
import '../theme.dart';

/// Фон: тёмно-синий градиент и медленно плывущие фиолетовые и синие пятна.
/// Если в системе отключены анимации, пятна стоят на месте.
class AuroraBackground extends StatefulWidget {
  const AuroraBackground({super.key, required this.child});

  final Widget child;

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<AuroraBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (still) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Palette.bgTop, Palette.bgBottom],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) =>
                  CustomPaint(painter: _AuroraPainter(_c.value)),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _AuroraPainter extends CustomPainter {
  _AuroraPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final a = t * 2 * math.pi;
    void blob(Offset center, double radius, Color color) {
      final paint = Paint()
        ..shader = RadialGradient(colors: [color, color.withValues(alpha: 0)])
            .createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, paint);
    }

    final w = size.width, h = size.height;
    blob(
      Offset(w * (0.2 + 0.08 * math.sin(a)), h * (0.15 + 0.05 * math.cos(a))),
      w * 0.75,
      Palette.accent.withValues(alpha: 0.16),
    );
    blob(
      Offset(
        w * (0.9 + 0.06 * math.cos(a * 2)),
        h * (0.45 + 0.06 * math.sin(a)),
      ),
      w * 0.7,
      Palette.accent2.withValues(alpha: 0.14),
    );
    blob(
      Offset(
        w * (0.3 + 0.07 * math.cos(a)),
        h * (0.95 + 0.04 * math.sin(a * 2)),
      ),
      w * 0.8,
      Palette.accent2.withValues(alpha: 0.12),
    );
  }

  @override
  bool shouldRepaint(_AuroraPainter old) => old.t != t;
}

/// Стеклянная карточка: размытие под ней, полупрозрачная заливка, тонкая
/// светлая рамка.
class Glass extends StatelessWidget {
  const Glass({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.radius = 28,
    this.highlight = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: 0.10),
                Colors.white.withValues(alpha: 0.03),
              ],
            ),
            border: Border.all(
              color: highlight
                  ? Palette.accent.withValues(alpha: 0.7)
                  : Palette.stroke,
              width: highlight ? 1.6 : 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Рамка фокуса для пульта телевизора и клавиатуры. Обёрнутая кнопка
/// получает фиолетовую рамку и чуть увеличивается, когда до неё дошли стрелками.
/// Пальцем по экрану рамка не появляется: Flutter различает эти режимы.
class FocusRing extends StatefulWidget {
  const FocusRing({
    super.key,
    required this.child,
    this.radius = 18,
    this.circle = false,
  });

  final Widget child;
  final double radius;
  final bool circle;

  @override
  State<FocusRing> createState() => _FocusRingState();
}

class _FocusRingState extends State<FocusRing> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    // Свой узел фокуса не заводим: лишний узел вокруг кнопки ломает переходы
    // стрелками. Вместо этого следим, внутри ли нас кнопка с фокусом.
    FocusManager.instance.addListener(_update);
    FocusManager.instance.addHighlightModeListener(_onMode);
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_update);
    FocusManager.instance.removeHighlightModeListener(_onMode);
    super.dispose();
  }

  void _onMode(FocusHighlightMode _) {
    if (mounted && _focused) setState(() {});
  }

  void _update() {
    if (!mounted) return;
    final focus = FocusManager.instance.primaryFocus?.context;
    var inside = false;
    if (focus != null && focus.mounted) {
      inside = focus == context;
      focus.visitAncestorElements((e) {
        if (e == context) inside = true;
        return !inside;
      });
    }
    if (inside != _focused) setState(() => _focused = inside);
  }

  @override
  Widget build(BuildContext context) {
    // На телевизоре касаний нет, и Flutter там может так и не переключиться
    // в режим клавиатуры: рамку показываем всегда, когда кнопка выбрана.
    final show =
        _focused &&
        (Device.isTv ||
            FocusManager.instance.highlightMode ==
                FocusHighlightMode.traditional);
    final shape = widget.circle ? BoxShape.circle : BoxShape.rectangle;
    final radius = widget.circle
        ? null
        : BorderRadius.circular(widget.radius + 3);
    return AnimatedScale(
      scale: show ? 1.06 : 1,
      duration: const Duration(milliseconds: 120),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: shape,
          borderRadius: radius,
          boxShadow: [
            if (show)
              // Зелёный акцент светлее фиолетового vnxLOGIC: свечение
              // слабее, иначе оно просвечивает сквозь стеклянную карточку и
              // глушит подписи.
              BoxShadow(
                color: Palette.accent.withValues(alpha: 0.26),
                blurRadius: 16,
              ),
          ],
        ),
        // Рамка есть всегда, просто прозрачная: если добавлять её только при
        // фокусе, Container меняет устройство, кнопка внутри пересоздаётся и
        // теряет фокус.
        child: Container(
          foregroundDecoration: BoxDecoration(
            shape: shape,
            borderRadius: radius,
            border: Border.all(
              color: show ? Palette.accentLight : Colors.transparent,
              width: 3,
            ),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Главная кнопка: фиолетовый градиент, мягкое свечение.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.height = 60,
    this.autofocus = false,
    this.focusNode,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;
  final bool autofocus;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final button = AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: enabled ? 1 : 0.45,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: Palette.accentGradient,
          borderRadius: BorderRadius.circular(height / 2),
          boxShadow: [
            if (enabled)
              BoxShadow(
                color: Palette.accent.withValues(alpha: 0.35),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(height / 2),
            onTap: onPressed,
            autofocus: autofocus,
            focusNode: focusNode,
            child: SizedBox(
              height: height,
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      Icon(icon, color: Palette.bgBottom, size: 24),
                      const SizedBox(width: 10),
                    ],
                    // Длинная подпись на узком экране уменьшается, а не
                    // вылезает за кнопку.
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          style: font(19, 800, color: Palette.bgBottom),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return FocusRing(radius: height / 2, child: button);
  }
}

/// Второстепенная кнопка: стеклянная, с фиолетовой надписью.
class GhostButton extends StatelessWidget {
  const GhostButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.autofocus = false,
    this.focusNode,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool autofocus;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return FocusRing(
      radius: 30,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onPressed,
          autofocus: autofocus,
          focusNode: focusNode,
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              color: Palette.surface,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Palette.stroke),
            ),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, color: Palette.accentLight, size: 22),
                    const SizedBox(width: 10),
                  ],
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        label,
                        style: font(17, 700, color: Palette.accentLight),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Круглая стеклянная кнопка с иконкой.
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.glow = false,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final bool glow;

  @override
  Widget build(BuildContext context) {
    final button = Material(
      type: MaterialType.transparency,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: glow
                ? Palette.accent.withValues(alpha: 0.18)
                : Palette.surface,
            border: Border.all(color: glow ? Palette.accent : Palette.stroke),
            boxShadow: [
              if (glow)
                BoxShadow(
                  color: Palette.accent.withValues(alpha: 0.45),
                  blurRadius: 18,
                ),
            ],
          ),
          child: Icon(icon, color: glow ? Palette.accentLight : Palette.text),
        ),
      ),
    );
    final ringed = FocusRing(circle: true, child: button);
    return tooltip == null ? ringed : Tooltip(message: tooltip!, child: ringed);
  }
}

/// Знак vnxBIOLOGY: ромб ◇ — контур, внутри закрашенный ромб и точка.
class LogoMark extends StatelessWidget {
  const LogoMark({super.key, this.size = 88});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _MarkPainter()),
  );
}

/// Знак vnxBIOLOGY: листок с прожилкой в кольце.
class _MarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    canvas.drawCircle(
      c,
      r * 0.92,
      Paint()..color = Palette.accent.withValues(alpha: 0.14),
    );
    canvas.drawCircle(
      c,
      r * 0.92,
      Paint()
        ..color = Palette.accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.07,
    );
    // Листок с наклоном 30°, прожилки целиком внутри листа (как значок
    // приложения в tool/make_icons.py).
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(math.pi / 6);
    final leaf = Path()
      ..moveTo(0, r * 0.68)
      ..quadraticBezierTo(-r * 0.9, r * 0.04, 0, -r * 0.68)
      ..quadraticBezierTo(r * 0.9, r * 0.04, 0, r * 0.68)
      ..close();
    canvas.drawPath(
      leaf,
      Paint()
        ..shader = const LinearGradient(
          colors: [Palette.accent, Palette.accent2],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromLTRB(-r, -r * 0.7, r, r * 0.7)),
    );
    Paint vein(double w) => Paint()
      ..color = Palette.bgBottom
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.butt
      ..strokeWidth = r * w;
    canvas.drawLine(Offset(0, r * 0.56), Offset(0, -r * 0.46), vein(0.055));
    for (final y0 in [0.24, -0.06]) {
      for (final sx in [-1.0, 1.0]) {
        canvas.drawLine(
          Offset(0, r * y0),
          Offset(sx * r * 0.2, r * (y0 - 0.12)),
          vein(0.035),
        );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MarkPainter old) => false;
}

/// Карточка-ссылка: режим, загадка дня, vnxAIRconnect.
class LinkCard extends StatelessWidget {
  const LinkCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.leading,
    this.trailing,
    this.highlight = false,
    this.autofocus = false,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? leading;
  final Widget? trailing;
  final bool highlight;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return FocusRing(
      radius: 22,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          autofocus: autofocus,
          onTap: onTap,
          child: Glass(
            radius: 22,
            highlight: highlight,
            padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
            child: Row(
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 14)],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: font(17, 800)),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: font(14, 500, color: Palette.textDim),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                trailing ??
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: Palette.textDim,
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

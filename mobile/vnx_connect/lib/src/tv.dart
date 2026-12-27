import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'room.dart';

/// Шрифт игры: размер, толщина, цвет — как `font()` в каждой игре серии.
typedef PartyFont = TextStyle Function(double size, int weight, {Color color});

/// Цвета и шрифт игры для общих частей экрана vnxAIRconnect: у каждой игры
/// свой акцент (vnxLOGIC — фиолетовый, vnxMATH — мятный, vnxBIOLOGY —
/// зелёный), а вид таблицы и адреса — один на всю серию.
class PartyLook {
  const PartyLook({
    required this.font,
    required this.accent,
    required this.accentLight,
    required this.text,
    required this.textDim,
    required this.gain,
    this.glow,
  });

  final PartyFont font;

  /// Цвет игры: рамка вокруг цифр, которые надо вводить, свечение.
  final Color accent;

  /// Светлый оттенок акцента: очки в таблице.
  final Color accentLight;
  final Color text;
  final Color textDim;

  /// Прибавка за раунд («+3»).
  final Color gain;

  /// Второй цвет свечения за таблицей; по умолчанию — прибавка.
  final Color? glow;
}

/// Медали таблицы: золото, серебро, бронза — по общим очкам.
abstract final class Medal {
  static const gold = Color(0xFFFFD25E);
  static const silver = Color(0xFFDDE4EF);
  static const bronze = Color(0xFFE79C63);

  /// Цвет медали места (с 1) или `null` — без медали.
  static Color? of(int place) => switch (place) {
    1 => gold,
    2 => silver,
    3 => bronze,
    _ => null,
  };
}

/// Адрес экрана по частям: «http://» · «192.168.31.» · «211» · «:55555».
/// В приложении на телефоне начало адреса и порт уже вписаны — набрать
/// остаётся только последнее число, его и выделяем.
typedef AddressParts = ({String scheme, String head, String last, String port});

AddressParts? splitAddress(String url) {
  final m = RegExp(
    r'^(https?://)?(\d{1,3}\.\d{1,3}\.\d{1,3}\.)(\d{1,3})(:\d+)?/?$',
  ).firstMatch(url.trim());
  if (m == null) return null;
  return (
    scheme: m.group(1) ?? '',
    head: m.group(2)!,
    last: m.group(3)!,
    port: m.group(4) ?? '',
  );
}

/// Адрес на экране: последнее число — в тонкой рамке цвета игры и чуть
/// крупнее, как под лупой: именно его набирают на телефоне.
class PartyAddress extends StatelessWidget {
  const PartyAddress({
    super.key,
    required this.url,
    required this.look,
    this.size = 24,
  });

  final String url;
  final PartyLook look;
  final double size;

  /// Адрес без «/» на конце — так его читают и набирают.
  String get address =>
      url.endsWith('/') ? url.substring(0, url.length - 1) : url;

  @override
  Widget build(BuildContext context) {
    final style = look.font(size, 800, color: look.text);
    final parts = splitAddress(url);
    if (parts == null) {
      return Text(address, style: style);
    }
    // Не шире места: на узком экране адрес целиком ужимается.
    return Semantics(
      label: address,
      excludeSemantics: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (parts.scheme.isNotEmpty)
              Text(
                parts.scheme,
                style: look.font(size * 0.8, 700, color: look.textDim),
              ),
            Text(parts.head, style: style),
            Container(
              key: const Key('url-last'),
              margin: const EdgeInsets.symmetric(horizontal: 2),
              padding: EdgeInsets.symmetric(horizontal: size * 0.25),
              decoration: BoxDecoration(
                color: look.accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(size * 0.3),
                border: Border.all(color: look.accent, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: look.accent.withValues(alpha: 0.35),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Text(
                parts.last,
                style: look.font(size + 3, 800, color: look.text),
              ),
            ),
            Text(parts.port, style: style),
          ],
        ),
      ),
    );
  }
}

/// Мягкое цветное свечение, которое медленно плывёт за блоком (таблица
/// лидеров). С выключенной анимацией (настройки доступности, тесты) — стоит.
class PartyGlow extends StatefulWidget {
  const PartyGlow({
    super.key,
    required this.look,
    required this.child,
    this.radius = 28,
  });

  final PartyLook look;
  final Widget child;

  /// Скругление блока, за которым свечение (как у его карточки).
  final double radius;

  @override
  State<PartyGlow> createState() => _PartyGlowState();
}

class _PartyGlowState extends State<PartyGlow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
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
  Widget build(BuildContext context) => Stack(
    children: [
      Positioned.fill(
        child: RepaintBoundary(
          child: CustomPaint(
            painter: _GlowPainter(
              _c,
              widget.look.accent,
              widget.look.glow ?? widget.look.gain,
              widget.radius,
            ),
          ),
        ),
      ),
      widget.child,
    ],
  );
}

class _GlowPainter extends CustomPainter {
  _GlowPainter(this.t, this.a, this.b, this.radius) : super(repaint: t);

  final Animation<double> t;
  final Color a;
  final Color b;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rr = RRect.fromRectAndRadius(rect, Radius.circular(radius));
    canvas.save();
    canvas.clipRRect(rr);
    final phase = t.value * 2 * math.pi;
    final r = math.max(size.width, size.height) * 0.75;
    void blob(Offset c, Color color, double alpha) {
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [
              color.withValues(alpha: alpha),
              color.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromCircle(center: c, radius: r)),
      );
    }

    blob(
      Offset(
        size.width * (0.2 + 0.12 * math.sin(phase)),
        size.height * (0.15 + 0.2 * math.cos(phase)),
      ),
      a,
      0.30,
    );
    blob(
      Offset(
        size.width * (0.85 + 0.1 * math.cos(phase * 1.3)),
        size.height * (0.9 + 0.15 * math.sin(phase * 1.3)),
      ),
      b,
      0.20,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_GlowPainter old) =>
      old.a != a || old.b != b || old.radius != radius;
}

/// Таблица лидеров. Места — по общим очкам: золото, серебро и бронза,
/// у первого места имя крупнее. Когда очки меняются, строки плавно
/// переезжают на новые места, а прибавка за раунд «выпрыгивает».
class PartyLeaderboard extends StatelessWidget {
  const PartyLeaderboard({
    super.key,
    required this.room,
    required this.look,
    this.points,
    this.rowHeight = 38,
    this.pointsShort,
  });

  final PartyRoom room;
  final PartyLook look;

  /// Очки за этот раунд по id игрока (итог раунда); `null` — итоги игры.
  final Map<int, int>? points;
  final double rowHeight;

  /// «+3» на языке игры; по умолчанию — просто «+3».
  final String Function(int n)? pointsShort;

  /// Порядок строк: по очкам, при равенстве — кто раньше пришёл. Один и
  /// тот же на каждой перерисовке, иначе строки прыгали бы зря.
  static List<PartyPlayer> order(PartyRoom room) =>
      [...room.players]..sort((a, b) {
        final byScore = b.score.compareTo(a.score);
        return byScore != 0 ? byScore : a.id.compareTo(b.id);
      });

  @override
  Widget build(BuildContext context) {
    final rows = order(room);
    final still = MediaQuery.disableAnimationsOf(context);
    final duration = still ? Duration.zero : const Duration(milliseconds: 650);
    return SizedBox(
      height: rows.length * rowHeight,
      child: Stack(
        children: [
          for (final (i, p) in rows.indexed)
            AnimatedPositioned(
              key: ValueKey(p.id),
              duration: duration,
              curve: Curves.easeOutCubic,
              left: 0,
              right: 0,
              top: i * rowHeight,
              height: rowHeight,
              child: _Row(
                player: p,
                place: room.placeOf(p),
                gained: points?[p.id] ?? 0,
                round: room.round,
                look: look,
                still: still,
                pointsShort: pointsShort ?? (n) => '+$n',
              ),
            ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.player,
    required this.place,
    required this.gained,
    required this.round,
    required this.look,
    required this.still,
    required this.pointsShort,
  });

  final PartyPlayer player;
  final int place;
  final int gained;
  final int round;
  final PartyLook look;
  final bool still;
  final String Function(int n) pointsShort;

  @override
  Widget build(BuildContext context) {
    // Медаль — только с очками: в начале игры у всех по нулям.
    final medal = player.score > 0 ? Medal.of(place) : null;
    final leader = medal == Medal.gold;
    final away = !player.connected;
    final nameColor = away
        ? look.textDim
        : leader
        ? Medal.gold
        : look.text;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Container(
        decoration: medal == null
            ? null
            : BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [
                    medal.withValues(alpha: leader ? 0.22 : 0.13),
                    medal.withValues(alpha: 0),
                  ],
                ),
              ),
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Row(
          children: [
            SizedBox(
              width: 34,
              child: medal == null
                  ? Text(
                      '$place.',
                      key: const Key('place'),
                      textAlign: TextAlign.center,
                      style: look.font(16, 800, color: look.textDim),
                    )
                  : Center(
                      child: Container(
                        key: const Key('medal'),
                        width: 26,
                        height: 26,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            center: const Alignment(-0.35, -0.4),
                            colors: [Colors.white, medal],
                            stops: const [0, 0.55],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: medal.withValues(alpha: 0.55),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: Text(
                          '$place',
                          style: look.font(
                            14,
                            800,
                            color: const Color(0xFF2A1E05),
                          ),
                        ),
                      ),
                    ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                player.name,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: look.font(leader ? 20 : 17, 800, color: nameColor),
              ),
            ),
            if (gained > 0)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: TweenAnimationBuilder<double>(
                  key: ValueKey('gain-$round'),
                  tween: Tween(begin: still ? 1 : 0.4, end: 1),
                  duration: still
                      ? Duration.zero
                      : const Duration(milliseconds: 520),
                  curve: Curves.elasticOut,
                  builder: (context, s, child) =>
                      Transform.scale(scale: s, child: child),
                  child: Text(
                    pointsShort(gained),
                    style: look.font(16, 800, color: look.gain),
                  ),
                ),
              ),
            Text(
              '${player.score}',
              style: look.font(
                leader ? 21 : 18,
                800,
                color: leader ? Medal.gold : look.accentLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

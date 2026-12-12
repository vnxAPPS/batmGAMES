import 'package:flutter/material.dart';

import '../logic/questions.dart';
import '../logic/session.dart';
import '../theme.dart';

/// Значок и цвет режима: на главной, в загадке дня и над вопросом.
(IconData, Color) modeLook(Mode m) => switch (m) {
  Mode.mixed => (Icons.shuffle_rounded, Palette.accentLight),
  Mode.flora => (Icons.local_florist_rounded, Palette.accent),
  Mode.fauna => (Icons.pets_rounded, Palette.amber),
  Mode.human => (Icons.accessibility_new_rounded, Palette.pink),
  Mode.micro => (Icons.biotech_rounded, Palette.accent2),
  Mode.myths => (Icons.fact_check_rounded, const Color(0xFFB9A2FF)),
};

(IconData, Color) categoryLook(Category c) =>
    modeLook(Mode.values.firstWhere((m) => m.category == c));

/// Круглый значок рубрики.
class CategoryBadge extends StatelessWidget {
  const CategoryBadge({super.key, required this.category, this.size = 52});

  final Category category;
  final double size;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = categoryLook(category);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Icon(icon, color: color, size: size * 0.55),
    );
  }
}

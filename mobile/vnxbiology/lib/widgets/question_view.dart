import 'package:flutter/material.dart';

import '../l10n.dart';
import '../logic/questions.dart';
import '../theme.dart';
import 'common.dart';
import 'looks.dart';

/// Как показать вариант: обычный, выбранный, верный или неверный.
enum OptionState { idle, selected, right, wrong }

/// Вопрос целиком: условие в карточке, вопрос, варианты ответа.
class QuestionView extends StatelessWidget {
  const QuestionView({
    super.key,
    required this.question,
    required this.onSelect,
    this.selected,
    this.reveal = false,
    this.wrong = const {},
    this.firstFocus,
    this.lettered = false,
  });

  final Question question;
  final ValueChanged<int>? onSelect;
  final int? selected;

  /// Показать верный ответ (после ответа, разбор).
  final bool reveal;

  /// Уже испробованные неверные варианты: красные, больше не нажимаются.
  final Set<int> wrong;

  /// Фокус первого ещё не испробованного варианта (для «Попробовать ещё раз»
  /// с пульта).
  final FocusNode? firstFocus;

  /// Буквы A–D цветами пульта vnxAIRconnect: так игроки сверяют экран и телефон.
  final bool lettered;

  OptionState _state(int i) {
    if (reveal && i == question.answer) return OptionState.right;
    if (wrong.contains(i)) return OptionState.wrong;
    if (reveal && i == selected) return OptionState.wrong;
    if (reveal) return OptionState.idle;
    return i == selected ? OptionState.selected : OptionState.idle;
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final q = question;
    final lines = q.premises;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Утверждение «правда или миф» — в карточке над вопросом.
        if (lines.isNotEmpty) ...[
          Glass(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
            radius: 22,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final line in lines)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      l.t(line),
                      textAlign: TextAlign.center,
                      style: font(20, 800),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ] else ...[
          Center(child: CategoryBadge(category: q.category)),
          const SizedBox(height: 14),
        ],
        Text(l.t(q.prompt), textAlign: TextAlign.center, style: font(19, 800)),
        const SizedBox(height: 18),
        _Options(
          question: q,
          state: _state,
          onSelect: onSelect,
          wrong: wrong,
          firstFocus: firstFocus,
          lettered: lettered,
        ),
      ],
    );
  }
}

class _Options extends StatelessWidget {
  const _Options({
    required this.question,
    required this.state,
    required this.onSelect,
    required this.wrong,
    required this.firstFocus,
    required this.lettered,
  });

  final Question question;
  final OptionState Function(int) state;
  final ValueChanged<int>? onSelect;
  final Set<int> wrong;
  final FocusNode? firstFocus;
  final bool lettered;

  /// Цвета букв как на пульте: A фиолетовая, B синяя, C жёлтая, D розовая.
  static const letterColors = Palette.letters;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final options = question.options;
    final first = [
      for (var i = 0; i < options.length; i++)
        if (!wrong.contains(i)) i,
    ].firstOrNull;
    OptionTile tile(int i, double height) => OptionTile(
      key: Key('option-$i'),
      label: l.optionLabel(i + 1, l.t(options[i].text)),
      state: state(i),
      onTap: onSelect == null || wrong.contains(i) ? null : () => onSelect!(i),
      focusNode: i == first ? firstFocus : null,
      height: height,
      // Буквы — ровным столбиком у левого края, текст — сразу за ними:
      // так A, B, C, D не «гуляют» от длины ответа.
      child: lettered && i < 4
          ? Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: letterColors[i],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'ABCD'[i],
                    style: font(16, 800, color: Palette.bgBottom),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    l.t(options[i].text),
                    textAlign: TextAlign.left,
                    style: font(17, 700),
                  ),
                ),
              ],
            )
          : Text(
              l.t(options[i].text),
              textAlign: TextAlign.center,
              style: font(17, 700),
            ),
    );
    final short = options.every((o) => l.t(o.text).length <= 14);
    if (!short) {
      return Column(
        children: [
          for (var i = 0; i < options.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: tile(i, 60),
            ),
        ],
      );
    }
    // Короткие варианты («Да» / «Нет», имена) — сеткой по два.
    return LayoutBuilder(
      builder: (context, c) {
        final width = (c.maxWidth - 10) / 2;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            for (var i = 0; i < options.length; i++)
              SizedBox(width: width, child: tile(i, 60)),
          ],
        );
      },
    );
  }
}

/// Кнопка-вариант. Подсвечивается выбором, верным и неверным ответом;
/// с пульта и клавиатуры получает рамку фокуса.
class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.child,
    required this.state,
    required this.onTap,
    required this.label,
    this.height = 64,
    this.focusNode,
  });

  final Widget child;
  final OptionState state;
  final VoidCallback? onTap;
  final double height;
  final FocusNode? focusNode;

  /// Подпись для экранного диктора: «Вариант 2: Да, следует».
  final String label;

  @override
  Widget build(BuildContext context) {
    final (border, bg) = switch (state) {
      OptionState.idle => (Palette.stroke, Palette.surface),
      OptionState.selected => (
        Palette.accent,
        Palette.accent.withValues(alpha: 0.2),
      ),
      OptionState.right => (Palette.mint, Palette.mint.withValues(alpha: 0.18)),
      OptionState.wrong => (
        Palette.error,
        Palette.error.withValues(alpha: 0.16),
      ),
    };
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: FocusRing(
        radius: 18,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onTap,
            focusNode: focusNode,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              constraints: BoxConstraints(minHeight: height),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: border,
                  width: state == OptionState.idle ? 1 : 2,
                ),
              ),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

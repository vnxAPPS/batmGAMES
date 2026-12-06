import 'package:flutter/material.dart';

import '../l10n.dart';
import '../logic/questions.dart';
import '../theme.dart';
import 'common.dart';
import 'figure_view.dart';

/// Как показать вариант: обычный, выбранный, верный или неверный.
enum OptionState { idle, selected, right, wrong }

/// Вопрос целиком: условие и варианты ответа.
class QuestionView extends StatelessWidget {
  const QuestionView({
    super.key,
    required this.question,
    required this.onSelect,
    this.selected,
    this.reveal = false,
  });

  final Question question;
  final ValueChanged<int>? onSelect;
  final int? selected;

  /// Показать верный ответ (тренировка, разбор).
  final bool reveal;

  OptionState _state(int i) {
    if (reveal) {
      if (i == question.answer) return OptionState.right;
      if (i == selected) return OptionState.wrong;
      return OptionState.idle;
    }
    return i == selected ? OptionState.selected : OptionState.idle;
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final q = question;
    final prompt = Text(
      l.t(q.prompt),
      textAlign: TextAlign.center,
      style: font(19, 800),
    );
    final context_ = _Context(question: q);
    final promptFirst =
        q is SequenceQuestion ||
        q is MatrixQuestion ||
        q is OddFigureQuestion ||
        q is OddNumberQuestion;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (promptFirst) ...[
          prompt,
          const SizedBox(height: 16),
          context_,
        ] else ...[
          context_,
          const SizedBox(height: 16),
          prompt,
        ],
        const SizedBox(height: 18),
        _Options(question: q, state: _state, onSelect: onSelect),
      ],
    );
  }
}

/// Условие: ряд, матрица, посылки, высказывания, история или пример шифра.
class _Context extends StatelessWidget {
  const _Context({required this.question});

  final Question question;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final q = question;
    Widget lines(List<String> items, {String? header}) => Glass(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      radius: 22,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (header != null) ...[
            Text(header, style: font(14, 600, color: Palette.textDim)),
            const SizedBox(height: 10),
          ],
          for (final s in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(s, style: font(17, 700)),
            ),
        ],
      ),
    );
    return switch (q) {
      SequenceQuestion() => _SequenceRow(question: q),
      MatrixQuestion() => _MatrixGrid(question: q),
      OddFigureQuestion() || OddNumberQuestion() => const SizedBox.shrink(),
      SyllogismQuestion() => lines([for (final p in q.premiseTexts) l.t(p)]),
      KnightsQuestion() => lines([
        for (final c in q.claims) l.t(c.text),
      ], header: l.knightsRule),
      OrderQuestion() => lines([l.t(q.story)]),
      CipherQuestion() => Glass(
        radius: 22,
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        child: Column(
          children: [
            Text(l.cipherExample, style: font(14, 600, color: Palette.textDim)),
            const SizedBox(height: 8),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '${l.t(q.example)}  →  ${l.t(q.exampleCoded)}',
                style: font(
                  28,
                  800,
                  color: Palette.accentLight,
                ).copyWith(letterSpacing: 3),
              ),
            ),
            const SizedBox(height: 10),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '${l.t(q.query)}  →  ?',
                style: font(28, 800).copyWith(letterSpacing: 3),
              ),
            ),
          ],
        ),
      ),
    };
  }
}

class _Cell extends StatelessWidget {
  const _Cell({this.child, this.question = false});

  final Widget? child;
  final bool question;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: question
          ? Palette.accent.withValues(alpha: 0.12)
          : Palette.surface,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: question
            ? Palette.accent.withValues(alpha: 0.7)
            : Palette.stroke,
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(6),
      child: question
          ? Center(
              child: FittedBox(
                child: Text('?', style: font(30, 800, color: Palette.accent)),
              ),
            )
          : child,
    ),
  );
}

class _SequenceRow extends StatelessWidget {
  const _SequenceRow({required this.question});

  final SequenceQuestion question;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final side = ((c.maxWidth - 4 * 8) / 5).clamp(40.0, 80.0);
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final f in question.shown) ...[
            SizedBox.square(
              dimension: side,
              child: _Cell(child: FigureView(f)),
            ),
            const SizedBox(width: 8),
          ],
          SizedBox.square(dimension: side, child: const _Cell(question: true)),
        ],
      );
    },
  );
}

class _MatrixGrid extends StatelessWidget {
  const _MatrixGrid({required this.question});

  final MatrixQuestion question;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final side = ((c.maxWidth - 2 * 8) / 3).clamp(48.0, 86.0);
      return Column(
        children: [
          for (var r = 0; r < 3; r++)
            Padding(
              padding: EdgeInsets.only(bottom: r < 2 ? 8 : 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var col = 0; col < 3; col++) ...[
                    SizedBox.square(
                      dimension: side,
                      child: (r == 2 && col == 2)
                          ? const _Cell(question: true)
                          : _Cell(child: FigureView(question.cell(r, col))),
                    ),
                    if (col < 2) const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
        ],
      );
    },
  );
}

class _Options extends StatelessWidget {
  const _Options({
    required this.question,
    required this.state,
    required this.onSelect,
  });

  final Question question;
  final OptionState Function(int) state;
  final ValueChanged<int>? onSelect;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final options = question.options;
    final longText = options.any(
      (o) => o is TextOption && l.t(o.text).length > 12,
    );
    if (longText) {
      return Column(
        children: [
          for (var i = 0; i < options.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: OptionTile(
                key: Key('option-$i'),
                label: l.optionLabel(
                  i + 1,
                  l.t((options[i] as TextOption).text),
                ),
                state: state(i),
                onTap: onSelect == null ? null : () => onSelect!(i),
                height: 58,
                child: Text(
                  l.t((options[i] as TextOption).text),
                  textAlign: TextAlign.center,
                  style: font(17, 700),
                ),
              ),
            ),
        ],
      );
    }
    final figures = options.first is FigureOption;
    return LayoutBuilder(
      builder: (context, c) {
        // Четыре фигуры в ряд, если влезают крупно; иначе сетка 2×2.
        final four = figures && c.maxWidth >= 4 * 76 + 3 * 10;
        final perRow = (four || options.length > 4)
            ? (options.length > 4 ? 3 : 4)
            : 2;
        final width = (c.maxWidth - (perRow - 1) * 10) / perRow;
        final height = figures ? width.clamp(60.0, 110.0) : 64.0;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            for (var i = 0; i < options.length; i++)
              SizedBox(
                width: width,
                child: OptionTile(
                  key: Key('option-$i'),
                  label: l.optionLabel(i + 1, switch (options[i]) {
                    TextOption(:final text) => l.t(text),
                    FigureOption() => null,
                  }),
                  state: state(i),
                  onTap: onSelect == null ? null : () => onSelect!(i),
                  height: height,
                  child: switch (options[i]) {
                    FigureOption(:final figure) => Padding(
                      padding: const EdgeInsets.all(8),
                      child: FigureView(figure),
                    ),
                    TextOption(:final text) => FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        l.t(text),
                        style: font(20, 800).copyWith(letterSpacing: 1),
                      ),
                    ),
                  },
                ),
              ),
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
  });

  final Widget child;
  final OptionState state;
  final VoidCallback? onTap;
  final double height;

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
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              height: height,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: border,
                  width: state == OptionState.idle ? 1 : 2,
                ),
              ),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

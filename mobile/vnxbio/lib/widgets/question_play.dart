import 'package:flutter/material.dart';

import '../host/host.dart';
import '../l10n.dart';
import '../logic/questions.dart';
import '../theme.dart';
import 'common.dart';
import 'question_view.dart';

/// Вопрос как задание в игре, как в vnxMATH: выбрал — сразу «Верно!» или
/// «Неверно». Верно — разбор логики и «Дальше». Неверно — «Попробовать ещё
/// раз» или «Показать ответ» с разбором. Неверные варианты остаются
/// красными и больше не нажимаются.
class QuestionPlay extends StatefulWidget {
  const QuestionPlay({
    super.key,
    required this.question,
    required this.nextLabel,
    required this.onNext,
    this.onFirstAnswer,
    this.onSolved,
    this.onClosed,
  });

  final Question question;
  final String nextLabel;
  final VoidCallback onNext;

  /// Первый выбранный вариант — он и идёт в зачёт теста.
  final ValueChanged<int>? onFirstAnswer;

  /// Решил сам, с первой или со следующей попытки, без показа ответа.
  final VoidCallback? onSolved;

  /// Вопрос закрыт (решён или ответ показан): дальше только разбор.
  final VoidCallback? onClosed;

  @override
  State<QuestionPlay> createState() => _QuestionPlayState();
}

enum _Phase { choosing, wrong, solved, revealed }

class _QuestionPlayState extends State<QuestionPlay> {
  final _wrong = <int>{};
  _Phase _phase = _Phase.choosing;
  final _actionFocus = FocusNode();
  final _optionFocus = FocusNode();
  final _feedbackKey = GlobalKey();
  final _titleKey = GlobalKey();

  Question get _q => widget.question;
  bool get _closed => _phase == _Phase.solved || _phase == _Phase.revealed;

  /// Сколько вариантов ещё не пробовали (вместе с верным).
  int get _untried => _q.options.length - _wrong.length;

  @override
  void dispose() {
    _actionFocus.dispose();
    _optionFocus.dispose();
    super.dispose();
  }

  void _pick(int i) {
    if (_closed || _wrong.contains(i)) return;
    if (_wrong.isEmpty) widget.onFirstAnswer?.call(i);
    if (i == _q.answer) {
      Host.instance.haptic(Haptic.correct);
      setState(() => _phase = _Phase.solved);
      widget.onSolved?.call();
      widget.onClosed?.call();
    } else {
      Host.instance.haptic(Haptic.wrong);
      setState(() {
        _wrong.add(i);
        _phase = _Phase.wrong;
      });
    }
    _showFeedback();
  }

  void _retry() {
    setState(() => _phase = _Phase.choosing);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _optionFocus.requestFocus();
    });
  }

  void _reveal() {
    setState(() => _phase = _Phase.revealed);
    widget.onClosed?.call();
    _showFeedback();
  }

  /// Карточка с ответом и кнопки должны быть на экране, а фокус — на
  /// главной кнопке (пульт ТВ). Если карточка выше экрана, видно её начало.
  void _showFeedback() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      _actionFocus.requestFocus();
      const d = Duration(milliseconds: 240);
      final block = _feedbackKey.currentContext;
      if (block != null) {
        await Scrollable.ensureVisible(
          block,
          duration: d,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        );
      }
      final title = _titleKey.currentContext;
      if (title != null && title.mounted) {
        await Scrollable.ensureVisible(
          title,
          duration: d,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final (title, color) = switch (_phase) {
      _Phase.solved => (l.correct, Palette.mint),
      _Phase.revealed => (l.rightAnswer, Palette.amber),
      _ => (l.wrong, Palette.error),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        QuestionView(
          question: _q,
          selected: _closed ? _q.answer : null,
          reveal: _closed,
          wrong: _wrong,
          firstFocus: _optionFocus,
          onSelect: _closed ? null : _pick,
        ),
        if (_phase != _Phase.choosing)
          Column(
            key: _feedbackKey,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 6),
              Glass(
                key: const Key('explanation'),
                radius: 22,
                highlight: _phase == _Phase.solved,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      key: _titleKey,
                      style: font(20, 800, color: color),
                    ),
                    const SizedBox(height: 8),
                    if (_phase == _Phase.wrong)
                      Text(l.wrongHint, style: font(15, 500))
                    else ...[
                      if (_phase == _Phase.revealed) ...[
                        Text(
                          l.t(_q.options[_q.answer].text),
                          key: const Key('right-answer'),
                          style: font(17, 800),
                        ),
                        const SizedBox(height: 8),
                      ],
                      Text(l.t(_q.explanation), style: font(15, 500)),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (_closed)
                PrimaryButton(
                  key: const Key('next'),
                  label: widget.nextLabel,
                  icon: Icons.arrow_forward_rounded,
                  focusNode: _actionFocus,
                  onPressed: widget.onNext,
                )
              else if (_untried > 1) ...[
                PrimaryButton(
                  key: const Key('try-again'),
                  label: l.tryAgain,
                  icon: Icons.refresh_rounded,
                  focusNode: _actionFocus,
                  onPressed: _retry,
                ),
                const SizedBox(height: 10),
                GhostButton(
                  key: const Key('show-answer'),
                  label: l.showAnswer,
                  icon: Icons.lightbulb_outline_rounded,
                  onPressed: _reveal,
                ),
              ] else
                // Остался один вариант — гадать нечего, сразу разбор.
                PrimaryButton(
                  key: const Key('show-answer'),
                  label: l.showAnswer,
                  icon: Icons.lightbulb_outline_rounded,
                  focusNode: _actionFocus,
                  onPressed: _reveal,
                ),
            ],
          ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../host/host.dart';
import '../l10n.dart';
import '../logic/bank.dart';
import '../logic/questions.dart';
import '../results_scope.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/question_view.dart';
import 'lesson_screen.dart';
import 'page.dart';

/// Темы тренировки с прогрессом.
class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final results = ResultsScope.of(context);
    return PageFrame(
      title: l.training,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, c) in activeCategories.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _CategoryTile(
                key: Key('category-${c.name}'),
                category: c,
                solved: byCategory(c)
                    .where((q) => results.trained(q.id))
                    .length,
                total: byCategory(c).length,
                autofocus: i == 0,
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    super.key,
    required this.category,
    required this.solved,
    required this.total,
    this.autofocus = false,
  });

  final Category category;
  final int solved;
  final int total;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final done = solved == total;
    return FocusRing(
      radius: 22,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          autofocus: autofocus,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => LessonScreen(category: category),
            ),
          ),
          child: Glass(
            radius: 22,
            highlight: done,
            padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.category(category), style: font(17, 800)),
                      const SizedBox(height: 2),
                      Text(
                        l.categoryHint(category),
                        style: font(14, 500, color: Palette.textDim),
                      ),
                    ],
                  ),
                ),
                Text(
                  '$solved/$total',
                  style: font(
                    15,
                    800,
                    color: done ? Palette.mint : Palette.accentLight,
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(Icons.chevron_right_rounded, color: Palette.textDim),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Вопросы одной темы по очереди, с проверкой и разбором сразу.
class TrainingRunScreen extends StatefulWidget {
  const TrainingRunScreen({super.key, required this.category});

  final Category category;

  @override
  State<TrainingRunScreen> createState() => _TrainingRunScreenState();
}

class _TrainingRunScreenState extends State<TrainingRunScreen> {
  late final List<Question> _questions = [
    for (final d in [1, 2, 3])
      ...byCategory(widget.category).where((q) => q.difficulty == d),
  ];
  int _index = 0;
  int? _selected;
  final _nextFocus = FocusNode();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Начинаем с первого нерешённого вопроса темы.
    if (_index == 0 && _selected == null) {
      final results = ResultsScope.of(context);
      final first = _questions.indexWhere((q) => !results.trained(q.id));
      _index = first < 0 ? 0 : first;
    }
  }

  @override
  void dispose() {
    _nextFocus.dispose();
    super.dispose();
  }

  void _select(int i) {
    if (_selected != null) return;
    final q = _questions[_index];
    final right = i == q.answer;
    Host.instance.haptic(right ? Haptic.correct : Haptic.wrong);
    setState(() => _selected = i);
    if (right) ResultsScope.of(context).markTrained(q.id);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _nextFocus.requestFocus();
    });
  }

  void _next() {
    if (_index + 1 >= _questions.length) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _index += 1;
      _selected = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final q = _questions[_index];
    final answered = _selected != null;
    final right = _selected == q.answer;
    return PageFrame(
      title:
          '${l.category(widget.category)} · ${_index + 1}/${_questions.length}',
      trailing: RoundIconButton(
        key: const Key('lesson'),
        icon: Icons.menu_book_rounded,
        tooltip: l.lesson,
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) =>
                LessonScreen(category: widget.category, thenPractice: false),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          QuestionView(
            key: ValueKey(q.id),
            question: q,
            selected: _selected,
            reveal: answered,
            onSelect: answered ? null : _select,
          ),
          if (answered) ...[
            const SizedBox(height: 6),
            Glass(
              key: const Key('explanation'),
              radius: 22,
              highlight: right,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    right ? l.correct : l.wrong,
                    style: font(
                      18,
                      800,
                      color: right ? Palette.mint : Palette.error,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(l.t(q.explanation), style: font(15, 500)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              key: const Key('next'),
              label: _index + 1 >= _questions.length ? l.categoryDone : l.next,
              icon: Icons.arrow_forward_rounded,
              focusNode: _nextFocus,
              onPressed: _next,
            ),
          ],
        ],
      ),
    );
  }
}

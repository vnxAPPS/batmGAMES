import 'package:flutter/material.dart';

import '../l10n.dart';
import '../logic/bank.dart';
import '../logic/questions.dart';
import '../results_scope.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/confetti.dart';
import '../widgets/question_play.dart';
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
  int _cheers = 0;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Начинаем с первого нерешённого вопроса темы.
    if (!_started) {
      _started = true;
      final results = ResultsScope.of(context);
      final first = _questions.indexWhere((q) => !results.trained(q.id));
      _index = first < 0 ? 0 : first;
    }
  }

  void _next() {
    if (_index + 1 >= _questions.length) {
      Navigator.of(context).pop();
      return;
    }
    setState(() => _index += 1);
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final q = _questions[_index];
    // Решил сам — короткий залп конфетти.
    return Confetti(
      trigger: _cheers,
      count: 50,
      child: PageFrame(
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
        child: QuestionPlay(
          key: ValueKey(q.id),
          question: q,
          nextLabel: _index + 1 >= _questions.length ? l.categoryDone : l.next,
          onSolved: () {
            ResultsScope.of(context).markTrained(q.id);
            setState(() => _cheers++);
          },
          onNext: _next,
        ),
      ),
    );
  }
}

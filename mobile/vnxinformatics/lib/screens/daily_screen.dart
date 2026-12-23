import 'package:flutter/material.dart';

import '../l10n.dart';
import '../logic/session.dart';
import '../results_scope.dart';
import '../theme.dart';
import '../widgets/confetti.dart';
import '../widgets/looks.dart';
import '../widgets/question_play.dart';
import 'page.dart';

/// Загадка дня: один вопрос на всех. Засчитывается первая попытка; серия
/// дней растёт, пока загадки решаются верно с первого раза.
class DailyScreen extends StatefulWidget {
  const DailyScreen({super.key, required this.day});

  final int day;

  @override
  State<DailyScreen> createState() => _DailyScreenState();
}

class _DailyScreenState extends State<DailyScreen> {
  int _cheers = 0;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final results = ResultsScope.of(context);
    final q = Daily.questionFor(widget.day);
    final (icon, color) = categoryLook(q.category);
    final streak = results.streakOn(widget.day);
    return Confetti(
      trigger: _cheers,
      count: 100,
      child: PageFrame(
        title: l.dailyNumber(widget.day),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 18),
                const SizedBox(width: 6),
                Text(
                  l.category(q.category),
                  style: font(13, 700, color: Palette.textDim),
                ),
                if (streak > 0) ...[
                  const SizedBox(width: 12),
                  Text(
                    l.streak(streak),
                    key: const Key('streak'),
                    style: font(13, 800, color: Palette.amber),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            QuestionPlay(
              question: q,
              nextLabel: l.done,
              onFirstAnswer: (i) {
                final right = i == q.answer;
                results.recordDaily(widget.day, right: right);
                if (right) setState(() => _cheers++);
              },
              onNext: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../l10n.dart';
import '../logic/questions.dart';
import '../logic/session.dart';
import '../results_scope.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/confetti.dart';
import '../widgets/question_view.dart';
import 'page.dart';
import 'test_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.session,
    this.newBest = false,
    this.timeUp = false,
  });

  final TestSession session;
  final bool newBest;
  final bool timeUp;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final s = session;
    // Новый рекорд или половина и больше — праздничный залп.
    return Confetti(
      fireOnStart: newBest || s.score >= 50,
      count: 110,
      child: PageFrame(
        title: l.yourResult,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Glass(
              highlight: newBest,
              child: Column(
                children: [
                  if (timeUp) ...[
                    Text(l.timeUp, style: font(15, 700, color: Palette.amber)),
                    const SizedBox(height: 8),
                  ],
                  _ScoreRing(score: s.score),
                  const SizedBox(height: 14),
                  Text(
                    l.t(levelFor(s.score)),
                    key: const Key('level'),
                    style: font(26, 800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${l.correctOf(s.correctCount, s.questions.length)} · ${l.timeSpent(s.elapsed)}',
                    style: font(15, 600, color: Palette.textDim),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l.firstTryCounts,
                    textAlign: TextAlign.center,
                    style: font(13, 500, color: Palette.textDim),
                  ),
                  if (newBest) ...[
                    const SizedBox(height: 10),
                    Text(
                      '🏆 ${l.newBest}',
                      style: font(16, 800, color: Palette.amber),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 18),
            PrimaryButton(
              key: const Key('again'),
              label: l.again,
              icon: Icons.refresh_rounded,
              autofocus: true,
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => TestScreen(
                    session: ResultsScope.of(context).freshTest(session.mode),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            GhostButton(
              key: const Key('home'),
              label: l.home,
              icon: Icons.home_outlined,
              onPressed: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: 28),
            Text(l.review, style: font(20, 800)),
            const SizedBox(height: 12),
            for (var i = 0; i < s.questions.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _ReviewItem(
                  number: i + 1,
                  question: s.questions[i],
                  answer: s.answers[i],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ScoreRing extends StatelessWidget {
  const _ScoreRing({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: score / 100),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => SizedBox.square(
        dimension: 150,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CircularProgressIndicator(
              value: v,
              strokeWidth: 10,
              strokeCap: StrokeCap.round,
              backgroundColor: Palette.surface,
              valueColor: const AlwaysStoppedAnimation(Palette.accent),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${(v * 100).round()}',
                    key: const Key('score'),
                    style: font(48, 800),
                  ),
                  Text(
                    l.points(score).replaceFirst('$score ', ''),
                    style: font(13, 600, color: Palette.textDim),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewItem extends StatefulWidget {
  const _ReviewItem({
    required this.number,
    required this.question,
    required this.answer,
  });

  final int number;
  final Question question;
  final int? answer;

  @override
  State<_ReviewItem> createState() => _ReviewItemState();
}

class _ReviewItemState extends State<_ReviewItem> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final q = widget.question;
    final right = widget.answer == q.answer;
    return Glass(
      padding: EdgeInsets.zero,
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: () => setState(() => _open = !_open),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
                child: Row(
                  children: [
                    Icon(
                      right ? Icons.check_circle_rounded : Icons.cancel_rounded,
                      color: right ? Palette.mint : Palette.error,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${widget.number}. ${l.category(q.category)}',
                        style: font(16, 700),
                      ),
                    ),
                    Icon(
                      _open
                          ? Icons.expand_less_rounded
                          : Icons.expand_more_rounded,
                      color: Palette.textDim,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_open)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  QuestionView(
                    question: q,
                    selected: widget.answer,
                    reveal: true,
                    onSelect: null,
                  ),
                  if (widget.answer == null)
                    Text(
                      '${l.yourAnswer}: ${l.noAnswer}',
                      style: font(14, 600, color: Palette.amber),
                    ),
                  const SizedBox(height: 6),
                  Text(
                    l.t(q.explanation),
                    style: font(15, 500, color: Palette.textDim),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';

import '../host/host.dart';
import '../l10n.dart';
import '../logic/session.dart';
import '../results_scope.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/question_play.dart';
import 'page.dart';
import 'result_screen.dart';

/// Тест на время: вопросы по очереди. После ответа сразу «Верно!» с разбором
/// или «Неверно» с выбором — попробовать ещё раз или посмотреть ответ. В
/// зачёт идёт первая попытка; пока открыт разбор, время не идёт.
class TestScreen extends StatefulWidget {
  const TestScreen({super.key, required this.session, this.limit = testTime});

  final TestSession session;
  final Duration limit;

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  int _index = 0;
  bool _finished = false;

  /// Вопрос закрыт и на экране разбор: таймер стоит.
  bool _paused = false;

  /// Прошедшее время считаем тиками таймера: так оно одинаково идёт и в
  /// приложении, и в тестах с поддельными часами.
  Duration _elapsed = Duration.zero;
  Timer? _ticker;

  TestSession get _s => widget.session;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _paused) return;
      _elapsed += const Duration(seconds: 1);
      if (_elapsed >= widget.limit) {
        _finish(timeUp: true);
      } else {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _next() {
    if (_finished) return;
    if (_index + 1 >= _s.questions.length) {
      _finish();
    } else {
      setState(() {
        _index += 1;
        _paused = false;
      });
    }
  }

  Future<void> _finish({bool timeUp = false}) async {
    if (_finished) return;
    _finished = true;
    _ticker?.cancel();
    _s.elapsed = _elapsed > widget.limit ? widget.limit : _elapsed;
    final results = ResultsScope.of(context);
    final navigator = Navigator.of(context);
    final best = await results.recordTest(_s.score);
    Host.instance.haptic(best ? Haptic.correct : Haptic.selection);
    navigator.pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) =>
            ResultScreen(session: _s, newBest: best, timeUp: timeUp),
      ),
    );
  }

  Future<void> _confirmLeave() async {
    final l = L10n.of(context);
    final leave = await showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Glass(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l.leaveTest, style: font(20, 800)),
              const SizedBox(height: 10),
              Text(
                l.leaveTestText,
                textAlign: TextAlign.center,
                style: font(15, 500, color: Palette.textDim),
              ),
              const SizedBox(height: 18),
              PrimaryButton(
                key: const Key('stay'),
                label: l.stay,
                autofocus: true,
                onPressed: () => Navigator.of(ctx).pop(false),
              ),
              const SizedBox(height: 10),
              GhostButton(
                key: const Key('leave'),
                label: l.leave,
                onPressed: () => Navigator.of(ctx).pop(true),
              ),
            ],
          ),
        ),
      ),
    );
    if (leave == true && mounted) {
      _finished = true;
      _ticker?.cancel();
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final left = widget.limit - _elapsed;
    final secs = left.isNegative ? 0 : left.inSeconds;
    final clock = '${secs ~/ 60}:${(secs % 60).toString().padLeft(2, '0')}';
    final q = _s.questions[_index];
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmLeave();
      },
      child: PageFrame(
        title: l.questionOf(_index + 1, _s.questions.length),
        backIcon: Icons.close_rounded,
        onBack: _confirmLeave,
        trailing: Container(
          key: const Key('clock'),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: secs < 60
                ? Palette.error.withValues(alpha: 0.18)
                : Palette.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: secs < 60 ? Palette.error : Palette.stroke,
            ),
          ),
          child: Text(
            clock,
            style: font(
              16,
              800,
              color: secs < 60 ? Palette.error : Palette.text,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: _index / _s.questions.length,
                minHeight: 6,
                backgroundColor: Palette.surface,
                valueColor: const AlwaysStoppedAnimation(Palette.accent),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l.category(q.category),
              textAlign: TextAlign.center,
              style: font(13, 700, color: Palette.textDim),
            ),
            const SizedBox(height: 12),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: QuestionPlay(
                key: ValueKey(q.id),
                question: q,
                nextLabel: _index + 1 >= _s.questions.length
                    ? l.toResult
                    : l.next,
                onFirstAnswer: (i) => _s.answers[_index] = i,
                onClosed: () => _paused = true,
                onNext: _next,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../host/host.dart';
import '../l10n.dart';
import '../progress_scope.dart';
import '../puzzles/daily.dart';
import '../puzzles/levels.dart';
import '../puzzles/model.dart';
import '../theme.dart';
import '../widgets/app_dialog.dart';
import '../widgets/common.dart';
import '../widgets/confetti.dart';
import '../widgets/puzzle_views.dart';

class PuzzleScreen extends StatefulWidget {
  const PuzzleScreen({super.key, required this.level}) : day = null;

  /// «Загадка дня» с номером [day]: не уровень, а одна загадка на сегодня.
  const PuzzleScreen.daily({super.key, required int this.day}) : level = -1;

  final int level;
  final int? day;

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen>
    with TickerProviderStateMixin {
  static const _maxDigits = 4;

  String _input = '';
  int _wrong = 0;
  bool _hint = false;
  bool _answer = false;
  bool _solved = false;
  String? _message;

  /// Время решения: часы идут с открытия уровня до верного ответа.
  final _watch = Stopwatch()..start();
  int? _ms;
  bool _record = false;
  int? _best;

  /// Каждый решённый уровень — залп конфетти.
  int _cheers = 0;

  /// Серия дней подряд после разгаданной загадки дня.
  int _streak = 0;

  Puzzle get _puzzle => switch (widget.day) {
    final day? => Daily.puzzleFor(day),
    null => levels[widget.level],
  };

  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );
  late final AnimationController _burst = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  /// Фокус на «Дальше» после верного ответа: с пульта достаточно нажать «ОК».
  final _nextFocus = FocusNode(debugLabel: 'next');

  static const _digitKeys = [
    LogicalKeyboardKey.digit0,
    LogicalKeyboardKey.digit1,
    LogicalKeyboardKey.digit2,
    LogicalKeyboardKey.digit3,
    LogicalKeyboardKey.digit4,
    LogicalKeyboardKey.digit5,
    LogicalKeyboardKey.digit6,
    LogicalKeyboardKey.digit7,
    LogicalKeyboardKey.digit8,
    LogicalKeyboardKey.digit9,
  ];
  static const _numpadKeys = [
    LogicalKeyboardKey.numpad0,
    LogicalKeyboardKey.numpad1,
    LogicalKeyboardKey.numpad2,
    LogicalKeyboardKey.numpad3,
    LogicalKeyboardKey.numpad4,
    LogicalKeyboardKey.numpad5,
    LogicalKeyboardKey.numpad6,
    LogicalKeyboardKey.numpad7,
    LogicalKeyboardKey.numpad8,
    LogicalKeyboardKey.numpad9,
  ];

  /// Цифры на пульте телевизора и на клавиатуре вводят ответ сразу, без
  /// хождения стрелками по экранной клавиатуре.
  Map<ShortcutActivator, VoidCallback> get _keyBindings => {
    for (var d = 0; d <= 9; d++) ...{
      SingleActivator(_digitKeys[d]): () => _press('$d'),
      SingleActivator(_numpadKeys[d]): () => _press('$d'),
    },
    const SingleActivator(LogicalKeyboardKey.backspace): () => _press('⌫'),
    const SingleActivator(LogicalKeyboardKey.delete): () => _press('⌫'),
  };

  @override
  void dispose() {
    _shake.dispose();
    _burst.dispose();
    _nextFocus.dispose();
    super.dispose();
  }

  void _press(String key) {
    if (_solved) return;
    Host.instance.haptic(Haptic.selection);
    setState(() {
      _message = null;
      if (key == '⌫') {
        if (_input.isNotEmpty) _input = _input.substring(0, _input.length - 1);
      } else if (_input.length < _maxDigits) {
        _input = _input == '0' ? key : _input + key;
      }
    });
  }

  Future<void> _check() async {
    if (_input.isEmpty || _solved) return;
    final puzzle = _puzzle;
    final progress = ProgressScope.of(context);
    final l = L10n.of(context);
    if (int.tryParse(_input) == puzzle.answer) {
      Host.instance.haptic(Haptic.correct);
      _watch.stop();
      final ms = _watch.elapsedMilliseconds;
      if (widget.day case final day?) {
        // Загадка дня: засчитывается раз в день, рекордов по времени нет.
        setState(() {
          _solved = true;
          _ms = ms;
          _cheers++;
        });
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _nextFocus.requestFocus();
        });
        _burst.forward(from: 0);
        await progress.recordDaily(day, right: !_answer);
        if (mounted) setState(() => _streak = progress.streakOn(day));
        return;
      }
      final before = progress.bestMs(widget.level);
      setState(() {
        _solved = true;
        _ms = ms;
        _best = before;
        _cheers++;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _nextFocus.requestFocus();
      });
      _burst.forward(from: 0);
      if (_hint || _answer) await progress.markHinted(widget.level);
      await progress.markSolved(widget.level);
      final record = await progress.recordTime(widget.level, ms);
      if (mounted && record) setState(() => _record = true);
    } else {
      Host.instance.haptic(Haptic.wrong);
      _shake.forward(from: 0);
      setState(() {
        _wrong++;
        _input = '';
        _message = l.wrong;
      });
    }
  }

  void _next() {
    if (widget.day != null) {
      Navigator.of(context).pop();
      return;
    }
    final nextLevel = widget.level + 1;
    if (nextLevel >= levels.length) {
      Navigator.of(context).pop();
      showAppDialog<void>(context, (_) => const AllDoneDialog());
      return;
    }
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 380),
        pageBuilder: (_, _, _) => PuzzleScreen(level: nextLevel),
        transitionsBuilder: (_, a, _, child) => FadeTransition(
          opacity: a,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0.06, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
            child: child,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final puzzle = _puzzle;
    final header = Row(
      children: [
        RoundIconButton(
          icon: Icons.arrow_back_rounded,
          onPressed: () => Navigator.of(context).pop(),
        ),
        Expanded(
          child: Text(
            switch (widget.day) {
              final day? => l.dailyNumber(day),
              null => l.level(widget.level + 1),
            },
            textAlign: TextAlign.center,
            style: font(20, 800),
          ),
        ),
        RoundIconButton(
          key: const Key('hint'),
          icon: Icons.lightbulb_outline_rounded,
          tooltip: l.hint,
          glow: _wrong >= 2 && !_hint,
          onPressed: () => setState(() => _hint = true),
        ),
      ],
    );
    final card = Expanded(
      child: AnimatedBuilder(
        animation: _shake,
        builder: (context, child) {
          final t = _shake.value;
          final dx = math.sin(t * math.pi * 6) * 14 * (1 - t);
          return Transform.translate(offset: Offset(dx, 0), child: child);
        },
        child: Glass(
          highlight: _solved,
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              // Задание — в одном месте и одним стилем у всех типов задач.
              Text(
                puzzle.task.of(l.lang),
                key: const Key('task'),
                textAlign: TextAlign.center,
                style: font(15, 600, color: Palette.textDim),
              ),
              const SizedBox(height: 12),
              // Задача видна целиком: на низком экране она ужимается, а не
              // уходит под край прокрутки.
              Expanded(
                child: LayoutBuilder(
                  builder: (context, c) => Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: SizedBox(
                        width: c.maxWidth,
                        child: PuzzleView(puzzle: puzzle, input: _input),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    final hint = AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      child: _hintPanel(l),
    );
    final message = SizedBox(
      height: 30,
      child: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Text(
            _message ?? '',
            key: ValueKey(_message),
            style: font(15, 700, color: Palette.error),
          ),
        ),
      ),
    );
    final keypad = Keypad(
      onKey: _press,
      onCheck: _input.isEmpty ? null : _check,
    );

    return Confetti(
      trigger: _cheers,
      count: 100,
      child: Scaffold(
      body: CallbackShortcuts(
        bindings: _keyBindings,
        child: AuroraBackground(
          child: SafeArea(
            child: Stack(
              children: [
                // Пока открыта карточка «Верно!», фокус не уходит за неё.
                ExcludeFocus(
                  excluding: _solved,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: LayoutBuilder(
                      builder: (context, c) {
                        // Горизонтальный экран (телевизор, планшет):
                        // задача слева, клавиатура справа.
                        if (c.maxWidth > c.maxHeight * 1.2) {
                          return Row(
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    header,
                                    const SizedBox(height: 14),
                                    card,
                                    hint,
                                    message,
                                  ],
                                ),
                              ),
                              const SizedBox(width: 24),
                              SizedBox(
                                width: math.min(400, c.maxWidth * 0.38),
                                child: Center(child: keypad),
                              ),
                            ],
                          );
                        }
                        return Column(
                          children: [
                            header,
                            const SizedBox(height: 14),
                            card,
                            hint,
                            message,
                            keypad,
                          ],
                        );
                      },
                    ),
                  ),
                ),
                if (_solved)
                  _SuccessOverlay(
                    burst: _burst,
                    onNext: _next,
                    rule: puzzle.explanation.of(l.lang),
                    nextFocus: _nextFocus,
                    nextLabel: widget.day == null ? l.next : l.done,
                    stats: [
                      if (_streak > 0)
                        _Stat(Icons.local_fire_department_rounded,
                            l.streak(_streak), Palette.amber, highlight: true),
                      if (_ms case final ms?)
                        _Stat(Icons.timer_outlined, l.clock(ms), Palette.mintLight),
                      if (!_hint && !_answer)
                        _Stat(Icons.star_rounded, l.noHints, Palette.amber),
                      if (_wrong == 0)
                        _Stat(Icons.check_circle_rounded, l.firstTry, Palette.mint),
                      if (_record)
                        _Stat(Icons.emoji_events_rounded, l.newRecord, Palette.amber,
                            highlight: true)
                      else if (_best case final best?)
                        _Stat(Icons.emoji_events_outlined, l.best(l.clock(best)),
                            Palette.textDim),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }

  Widget _hintPanel(L10n l) {
    if (!_hint) return const SizedBox(width: double.infinity);
    final puzzle = _puzzle;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Glass(
        radius: 20,
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
        child: Row(
          children: [
            const Icon(Icons.lightbulb_rounded, color: Palette.amber, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                (_answer ? puzzle.solution : puzzle.hint).of(l.lang),
                style: font(15, 600),
              ),
            ),
            if (!_answer)
              TextButton(
                onPressed: () => setState(() => _answer = true),
                child: Text(
                  l.showAnswer,
                  style: font(14, 700, color: Palette.mintLight),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class Keypad extends StatelessWidget {
  const Keypad({super.key, required this.onKey, required this.onCheck});

  final ValueChanged<String> onKey;
  final VoidCallback? onCheck;

  @override
  Widget build(BuildContext context) {
    const rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['⌫', '0', '✓'],
    ];
    final l = L10n.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              children: [
                for (final (i, k) in row.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: k == '✓'
                        ? Semantics(
                            button: true,
                            label: l.check,
                            child: MintButton(
                              key: const Key('check'),
                              label: '✓',
                              height: 56,
                              onPressed: onCheck,
                            ),
                          )
                        // С «1» начинается управление с пульта.
                        : _Key(
                            label: k,
                            onTap: () => onKey(k),
                            autofocus: k == '1',
                          ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _Key extends StatelessWidget {
  const _Key({
    required this.label,
    required this.onTap,
    this.autofocus = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return FocusRing(
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          key: Key('key-$label'),
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          autofocus: autofocus,
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              color: Palette.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Palette.stroke),
            ),
            alignment: Alignment.center,
            child: label == '⌫'
                ? const Icon(Icons.backspace_outlined, color: Palette.textDim)
                : Text(label, style: font(24, 700)),
          ),
        ),
      ),
    );
  }
}

class _SuccessOverlay extends StatelessWidget {
  const _SuccessOverlay({
    required this.burst,
    required this.onNext,
    required this.rule,
    required this.nextFocus,
    required this.nextLabel,
    this.stats = const [],
  });

  /// «Дальше» после уровня, «Готово» после загадки дня.
  final String nextLabel;

  final AnimationController burst;

  /// Карточка результата: время, без подсказок, с первой попытки, рекорд.
  final List<Widget> stats;
  final VoidCallback onNext;

  /// Объяснение задачи законченной фразой: после ответа видно, почему он
  /// верный. Переносится на сколько угодно строк, не обрезается.
  final String rule;
  final FocusNode nextFocus;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    // Карточка одинаковая на любом экране: не шире 440, на низком экране
    // (телевизор, телефон боком) значок меньше, длинный текст прокручивается.
    final compact = MediaQuery.sizeOf(context).height < 640;
    final burstSize = compact ? 104.0 : 140.0;
    final badge = compact ? 64.0 : 84.0;
    return Positioned.fill(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 300),
        builder: (context, v, child) => BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6 * v, sigmaY: 6 * v),
          child: ColoredBox(
            color: Palette.bgBottom.withValues(alpha: 0.55 * v),
            child: Opacity(opacity: v, child: child),
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Glass(
                highlight: true,
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: burstSize,
                        height: burstSize,
                        child: AnimatedBuilder(
                          animation: burst,
                          builder: (context, _) => CustomPaint(
                            painter: _BurstPainter(burst.value),
                            child: Center(
                              child: Transform.scale(
                                scale: Curves.elasticOut.transform(
                                  burst.value.clamp(0, 1),
                                ),
                                child: Container(
                                  width: badge,
                                  height: badge,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: Palette.mintGradient,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Palette.mint.withValues(
                                          alpha: 0.5,
                                        ),
                                        blurRadius: 30,
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.check_rounded,
                                    size: badge * 0.6,
                                    color: Palette.bgBottom,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(l.correct, style: font(30, 800)),
                      if (stats.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Wrap(
                          key: const Key('stats'),
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: stats,
                        ),
                      ],
                      const SizedBox(height: 10),
                      Text(
                        rule,
                        key: const Key('rule'),
                        textAlign: TextAlign.center,
                        style: font(15, 600, color: Palette.textDim),
                      ),
                      const SizedBox(height: 22),
                      MintButton(
                        key: const Key('next'),
                        label: nextLabel,
                        icon: Icons.arrow_forward_rounded,
                        onPressed: onNext,
                        focusNode: nextFocus,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BurstPainter extends CustomPainter {
  _BurstPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    if (t == 0 || t == 1) return;
    final c = size.center(Offset.zero);
    final colors = [
      Palette.mint,
      Palette.blue,
      Palette.mintLight,
      Palette.amber,
    ];
    for (var i = 0; i < 18; i++) {
      final a = i * 2 * math.pi / 18;
      final d = 30 + 46 * Curves.easeOutCubic.transform(t);
      final p = c + Offset(math.cos(a) * d, math.sin(a) * d);
      canvas.drawCircle(
        p,
        4 * (1 - t) + 1,
        Paint()..color = colors[i % colors.length].withValues(alpha: 1 - t),
      );
    }
  }

  @override
  bool shouldRepaint(_BurstPainter old) => old.t != t;
}

class AllDoneDialog extends StatelessWidget {
  const AllDoneDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    // Все загадки решены — большой залп на весь экран.
    return Confetti(
      fireOnStart: true,
      count: 150,
      child: AppDialog(
      top: const Icon(
        Icons.emoji_events_rounded,
        size: 56,
        color: Palette.amber,
      ),
      title: l.allDone,
      text: l.allDoneText(levels.length),
      actions: [
        MintButton(
          label: l.home,
          height: 52,
          autofocus: true,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    ),
    );
  }
}

/// Плашка карточки результата: значок и короткая подпись.
class _Stat extends StatelessWidget {
  const _Stat(this.icon, this.text, this.color, {this.highlight = false});

  final IconData icon;
  final String text;
  final Color color;
  final bool highlight;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: highlight ? color.withValues(alpha: 0.16) : Palette.surface,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: highlight ? color : Palette.stroke),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 17, color: color),
        const SizedBox(width: 6),
        Text(text, style: font(14, 700, color: highlight ? color : Palette.text)),
      ],
    ),
  );
}

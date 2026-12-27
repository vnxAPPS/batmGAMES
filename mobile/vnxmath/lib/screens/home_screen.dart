import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n.dart';
import '../progress_scope.dart';
import '../puzzles/daily.dart';
import '../puzzles/levels.dart';
import '../theme.dart';
import '../version.dart';
import '../widgets/app_dialog.dart';
import '../widgets/common.dart';
import 'levels_screen.dart';
import 'puzzle_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.now});

  /// Часы для «загадки дня»; в тестах — подставные.
  final DateTime Function()? now;

  void _play(BuildContext context) {
    final progress = ProgressScope.of(context);
    if (progress.allSolved) {
      showAppDialog<void>(context, (_) => const AllDoneDialog());
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PuzzleScreen(level: progress.firstUnsolved),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final progress = ProgressScope.of(context);
    final solved = progress.solvedCount;
    final day = Daily.dayNumber((now ?? DateTime.now)());
    final dailyDone = progress.dailyDone(day);
    final streak = progress.streakOn(day);
    // Справа вверху: настройки (там vnxAIRconnect) и «О приложении».
    final about = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        RoundIconButton(
          key: const Key('settings'),
          icon: Icons.settings_rounded,
          tooltip: l.settings,
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
          ),
        ),
        const SizedBox(width: 10),
        RoundIconButton(
          key: const Key('about'),
          icon: Icons.info_outline_rounded,
          tooltip: l.about,
          onPressed: () =>
              showAppDialog<void>(context, (_) => const _AboutDialog()),
        ),
      ],
    );
    Widget title({bool compact = false}) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        LogoMark(size: compact ? 48 : 96),
        SizedBox(height: compact ? 10 : 28),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'vnx',
                style: font(compact ? 40 : 46, 500, color: Palette.textDim),
              ),
              WidgetSpan(
                alignment: PlaceholderAlignment.baseline,
                baseline: TextBaseline.alphabetic,
                child: ShaderMask(
                  shaderCallback: (r) => Palette.mintGradient.createShader(r),
                  child: Text(
                    'MATH',
                    style: font(compact ? 40 : 46, 800, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(l.tagline, style: font(20, 700)),
        if (!compact) ...[
          const SizedBox(height: 10),
          Text(
            l.subtitle,
            textAlign: TextAlign.center,
            style: font(15, 500, color: Palette.textDim),
          ),
        ],
      ],
    );
    final actions = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Загадка дня — первой: с пульта её выбирает «ОК», пока она не
        // пройдена.
        LinkCard(
          key: const Key('daily'),
          title: l.dailyNumber(day),
          subtitle: [
            if (!dailyDone)
              l.dailyNew
            else if (progress.dailyRight)
              l.dailySolved
            else
              l.dailyMissed,
            if (streak > 0) l.streak(streak),
          ].join(' · '),
          highlight: !dailyDone,
          autofocus: !dailyDone,
          leading: Icon(
            dailyDone
                ? (progress.dailyRight
                      ? Icons.check_circle_rounded
                      : Icons.event_available_rounded)
                : Icons.wb_sunny_rounded,
            color: dailyDone ? Palette.mint : Palette.amber,
            size: 30,
          ),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => PuzzleScreen.daily(day: day),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Glass(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.solvedOf(solved, levels.length), style: font(16, 700)),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: solved / levels.length),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOutCubic,
                  builder: (context, v, _) => Stack(
                    children: [
                      Container(height: 10, color: Palette.surface),
                      FractionallySizedBox(
                        widthFactor: v,
                        child: Container(
                          height: 10,
                          decoration: const BoxDecoration(
                            gradient: Palette.mintGradient,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        MintButton(
          key: const Key('play'),
          label: solved == 0 ? l.play : l.continueGame,
          icon: Icons.play_arrow_rounded,
          // Загадка дня пройдена — с пульта первым выбрано «Играть».
          autofocus: dailyDone,
          onPressed: () => _play(context),
        ),
        const SizedBox(height: 12),
        GhostButton(
          key: const Key('levels'),
          label: l.levels,
          icon: Icons.grid_view_rounded,
          onPressed: () => Navigator.of(
            context,
          ).push(MaterialPageRoute<void>(builder: (_) => const LevelsScreen())),
        ),
      ],
    );
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, c) {
              // Горизонтальный экран (телевизор, планшет): название слева,
              // прогресс и кнопки справа.
              if (c.maxWidth > c.maxHeight * 1.2) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                  child: Column(
                    children: [
                      Align(alignment: Alignment.centerRight, child: about),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Center(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: SizedBox(width: 420, child: title()),
                                ),
                              ),
                            ),
                            const SizedBox(width: 32),
                            SizedBox(
                              width: math.min(420, c.maxWidth * 0.42),
                              child: Center(
                                child: SingleChildScrollView(child: actions),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }
              final compact = c.maxHeight < 800;
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: c.maxHeight),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Column(
                      children: [
                        Align(alignment: Alignment.centerRight, child: about),
                        SizedBox(height: c.maxHeight * (compact ? 0.01 : 0.04)),
                        title(compact: compact),
                        SizedBox(height: c.maxHeight * (compact ? 0.02 : 0.05)),
                        actions,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AboutDialog extends StatelessWidget {
  const _AboutDialog();

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    return AppDialog(
      title: l.about,
      text: l.aboutText,
      below: appVersion.isEmpty
          ? null
          : Text(
              l.versionLine(appVersion, appBuild),
              key: const Key('version'),
              textAlign: TextAlign.center,
              style: font(13, 600, color: Palette.textDim),
            ),
      actions: [
        MintButton(
          label: l.close,
          height: 52,
          autofocus: true,
          onPressed: () => Navigator.of(context).pop(),
        ),
        GhostButton(
          label: l.resetProgress,
          icon: Icons.restart_alt_rounded,
          onPressed: () async {
            final ok = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                backgroundColor: Palette.bgTop,
                title: Text(l.resetProgress, style: font(20, 800)),
                content: Text(
                  l.resetConfirm,
                  style: font(15, 500, color: Palette.textDim),
                ),
                actions: [
                  TextButton(
                    autofocus: true,
                    onPressed: () => Navigator.of(ctx).pop(false),
                    child: Text(l.cancel),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    child: Text(
                      l.reset,
                      style: const TextStyle(color: Palette.error),
                    ),
                  ),
                ],
              ),
            );
            if (ok == true && context.mounted) {
              await ProgressScope.of(context).reset();
            }
          },
        ),
      ],
    );
  }
}

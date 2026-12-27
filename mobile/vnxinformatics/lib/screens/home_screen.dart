import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n.dart';
import '../logic/session.dart';
import '../results_scope.dart';
import '../theme.dart';
import '../version.dart';
import '../widgets/app_dialog.dart';
import '../widgets/common.dart';
import '../widgets/looks.dart';
import 'daily_screen.dart';
import 'settings_screen.dart';
import 'test_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.now});

  /// Часы для «загадки дня»; в тестах — подставные.
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final results = ResultsScope.of(context);
    final day = Daily.dayNumber((now ?? DateTime.now)());
    final dailyDone = results.dailyDone(day);
    final streak = results.streakOn(day);
    // Справа вверху: настройки (там vnxAIRconnect и язык) и «О приложении».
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
        LogoMark(size: compact ? 60 : 92),
        SizedBox(height: compact ? 12 : 24),
        // INFORMATICS длиннее прежних названий: на узком экране надпись
        // уменьшается, а не вылезает за край.
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'vnx',
                  style: font(compact ? 36 : 42, 500, color: Palette.textDim),
                ),
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: ShaderMask(
                    shaderCallback: (r) =>
                        Palette.accentGradient.createShader(r),
                    child: Text(
                      'INFORMATICS',
                      style: font(compact ? 36 : 42, 800, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(l.tagline, textAlign: TextAlign.center, style: font(20, 700)),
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
    void play(Mode m) => Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            TestScreen(session: ResultsScope.of(context).freshTest(m)),
      ),
    );
    Widget actions({int columns = 2}) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LinkCard(
          key: const Key('daily'),
          title: l.dailyNumber(day),
          subtitle: [
            if (!dailyDone)
              l.dailyNew
            else if (results.dailyRight)
              l.dailySolved
            else
              l.dailyMissed,
            if (streak > 0) l.streak(streak),
          ].join(' · '),
          highlight: !dailyDone,
          autofocus: !dailyDone,
          leading: Icon(
            dailyDone
                ? (results.dailyRight
                      ? Icons.check_circle_rounded
                      : Icons.event_available_rounded)
                : Icons.wb_sunny_rounded,
            color: dailyDone ? Palette.mint : Palette.amber,
            size: 30,
          ),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => DailyScreen(day: day)),
          ),
        ),
        const SizedBox(height: 18),
        Text(l.chooseMode, style: font(15, 700, color: Palette.textDim)),
        const SizedBox(height: 10),
        _ModeGrid(columns: columns, autofocusFirst: dailyDone, onPlay: play),
        const SizedBox(height: 10),
        Text(
          l.quizInfo(quizLength),
          textAlign: TextAlign.center,
          style: font(13, 600, color: Palette.textDim),
        ),
      ],
    );
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, c) {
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
                                  child: SizedBox(width: 400, child: title()),
                                ),
                              ),
                            ),
                            const SizedBox(width: 32),
                            SizedBox(
                              width: math.min(600, c.maxWidth * 0.56),
                              child: Center(
                                child: SingleChildScrollView(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  child: actions(columns: 3),
                                ),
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
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    child: Column(
                      children: [
                        Align(alignment: Alignment.centerRight, child: about),
                        SizedBox(height: c.maxHeight * (compact ? 0.01 : 0.03)),
                        title(compact: compact),
                        SizedBox(
                          height: c.maxHeight * (compact ? 0.025 : 0.04),
                        ),
                        actions(),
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

/// Режимы плиткой в два столбца.
class _ModeGrid extends StatelessWidget {
  const _ModeGrid({
    required this.onPlay,
    this.columns = 2,
    this.autofocusFirst = false,
  });

  final ValueChanged<Mode> onPlay;

  /// Два столбца на телефоне, три на широком экране (телевизор): так все
  /// режимы помещаются без прокрутки.
  final int columns;
  final bool autofocusFirst;

  @override
  Widget build(BuildContext context) {
    const modes = Mode.values;
    return Column(
      children: [
        for (var row = 0; row < modes.length; row += columns) ...[
          if (row > 0) const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (
                  var i = row;
                  i < row + columns && i < modes.length;
                  i++
                ) ...[
                  if (i > row) const SizedBox(width: 10),
                  Expanded(
                    child: _ModeTile(
                      mode: modes[i],
                      autofocus: autofocusFirst && i == 0,
                      onTap: () => onPlay(modes[i]),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _ModeTile extends StatelessWidget {
  const _ModeTile({
    required this.mode,
    required this.onTap,
    this.autofocus = false,
  });

  final Mode mode;
  final VoidCallback onTap;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final best = ResultsScope.of(context).best(mode);
    final (icon, color) = modeLook(mode);
    return FocusRing(
      radius: 20,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          key: Key('mode-${mode.name}'),
          borderRadius: BorderRadius.circular(20),
          autofocus: autofocus,
          onTap: onTap,
          child: Glass(
            radius: 20,
            padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.16),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, color: color, size: 21),
                    ),
                    const Spacer(),
                    if (best != null)
                      Text(
                        '$best',
                        key: Key('best-${mode.name}'),
                        style: font(17, 800, color: color),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  l.mode(mode),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: font(16, 800),
                ),
                const SizedBox(height: 2),
                Text(
                  l.modeHint(mode),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: font(12.5, 500, color: Palette.textDim),
                ),
              ],
            ),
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
      top: const LogoMark(size: 56),
      title: 'vnxINFORMATICS',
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
        GhostButton(
          label: l.close,
          autofocus: true,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

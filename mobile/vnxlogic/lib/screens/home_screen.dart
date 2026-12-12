import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n.dart';
import '../logic/session.dart';
import '../results_scope.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'settings_screen.dart';
import 'test_screen.dart';
import 'textbook_screen.dart';
import 'training_screen.dart';
import '../version.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final results = ResultsScope.of(context);
    final best = results.best;
    // Справа вверху: настройки (там vnxCONNECT) и «О приложении».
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
          onPressed: () => showDialog<void>(
            context: context,
            builder: (_) => const _AboutDialog(),
          ),
        ),
      ],
    );
    // На невысоком экране (телефон 16:9) — логотип меньше и без подзаголовка,
    // чтобы учебник, тест и тренировка помещались без прокрутки.
    Widget title({bool compact = false}) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        LogoMark(size: compact ? 64 : 96),
        SizedBox(height: compact ? 14 : 28),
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
                  shaderCallback: (r) => Palette.accentGradient.createShader(r),
                  child: Text(
                    'LOGIC',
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
        LinkCard(
          key: const Key('textbook'),
          title: l.textbook,
          subtitle: l.textbookCard,
          highlight: true,
          leading: const Icon(
            Icons.menu_book_rounded,
            color: Palette.accentLight,
            size: 30,
          ),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const TextbookScreen()),
          ),
        ),
        const SizedBox(height: 14),
        Glass(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.bestResult,
                      style: font(14, 600, color: Palette.textDim),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      best == null ? l.noResultYet : l.t(levelFor(best)),
                      key: const Key('best-level'),
                      style: font(18, 800),
                    ),
                  ],
                ),
              ),
              if (best != null)
                Text(
                  '$best',
                  key: const Key('best-score'),
                  style: font(34, 800, color: Palette.accentLight),
                ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        PrimaryButton(
          key: const Key('take-test'),
          label: l.takeTest,
          icon: Icons.play_arrow_rounded,
          autofocus: true,
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => TestScreen(session: TestSession.random()),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l.testInfo(testLength, testTime.inMinutes),
          style: font(13, 600, color: Palette.textDim),
        ),
        const SizedBox(height: 14),
        GhostButton(
          key: const Key('training'),
          label: l.training,
          icon: Icons.school_outlined,
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const TrainingScreen()),
          ),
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
                        SizedBox(height: c.maxHeight * (compact ? 0.02 : 0.05)),
                        title(compact: compact),
                        SizedBox(height: c.maxHeight * (compact ? 0.03 : 0.05)),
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
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Glass(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const LogoMark(size: 56),
            const SizedBox(height: 14),
            Text('vnxLOGIC', style: font(22, 800)),
            const SizedBox(height: 10),
            Text(
              l.aboutText,
              textAlign: TextAlign.center,
              style: font(15, 500, color: Palette.textDim),
            ),
            if (appVersion.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                l.versionLine(appVersion, appBuild),
                key: const Key('version'),
                style: font(13, 600, color: Palette.textDim),
              ),
            ],
            const SizedBox(height: 18),
            GhostButton(
              label: l.close,
              autofocus: true,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../l10n.dart';
import '../logic/textbook.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'lesson_screen.dart';
import 'page.dart';
import 'training_screen.dart';

/// Карточка-ссылка в стиле рубрик тренировки.
class LinkCard extends StatelessWidget {
  const LinkCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.leading,
    this.highlight = false,
    this.autofocus = false,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? leading;
  final bool highlight;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return FocusRing(
      radius: 22,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          autofocus: autofocus,
          onTap: onTap,
          child: Glass(
            radius: 22,
            highlight: highlight,
            padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
            child: Row(
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 14)],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: font(17, 800)),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: font(14, 500, color: Palette.textDim),
                      ),
                    ],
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

/// Оглавление учебника.
class TextbookScreen extends StatelessWidget {
  const TextbookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    return PageFrame(
      title: l.textbook,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              l.textbookHint,
              style: font(15, 500, color: Palette.textDim),
            ),
          ),
          for (final (i, ch) in textbook.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: LinkCard(
                key: Key('chapter-$i'),
                title: l.t(ch.title),
                subtitle: l.chapterOf(i + 1, textbook.length),
                autofocus: i == 0,
                leading: _Number(i + 1),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => ChapterScreen(i)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Number extends StatelessWidget {
  const _Number(this.n);

  final int n;

  @override
  Widget build(BuildContext context) => Container(
    width: 36,
    height: 36,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      gradient: Palette.accentGradient,
    ),
    child: Text('$n', style: font(16, 800, color: Colors.white)),
  );
}

/// Одна глава: абзацы, правила в рамках, примеры; внизу — к задачам и дальше.
class ChapterScreen extends StatelessWidget {
  const ChapterScreen(this.index, {super.key});

  final int index;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final ch = textbook[index];
    final last = index == textbook.length - 1;
    Widget block(Block b) => switch (b.kind) {
      BlockKind.text => Text(l.t(b.text), style: font(16, 500)),
      BlockKind.rule => Glass(
        radius: 22,
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.t(b.title!),
              style: font(16, 800, color: Palette.accentLight),
            ),
            const SizedBox(height: 6),
            Text(l.t(b.text), style: font(16, 500)),
          ],
        ),
      ),
      BlockKind.example => Glass(
        radius: 22,
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.example, style: font(14, 700, color: Palette.amber)),
            const SizedBox(height: 6),
            Text(l.t(b.text), style: font(16, 500)),
          ],
        ),
      ),
    };
    void practice() {
      final c = ch.practice;
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              c == null ? const TrainingScreen() : LessonScreen(category: c),
        ),
      );
    }

    return PageFrame(
      title: l.chapterOf(index + 1, textbook.length),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.t(ch.title),
            key: const Key('chapter-title'),
            style: font(26, 800),
          ),
          for (final b in ch.blocks)
            Padding(padding: const EdgeInsets.only(top: 14), child: block(b)),
          const SizedBox(height: 24),
          if (last)
            PrimaryButton(
              key: const Key('to-contents'),
              label: l.toContents,
              icon: Icons.menu_book_rounded,
              autofocus: true,
              onPressed: () => Navigator.of(context).pop(),
            )
          else
            PrimaryButton(
              key: const Key('next-chapter'),
              label: l.nextChapter,
              icon: Icons.arrow_forward_rounded,
              autofocus: true,
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => ChapterScreen(index + 1),
                ),
              ),
            ),
          if (ch.practice != null || ch.practiceAll) ...[
            const SizedBox(height: 12),
            GhostButton(
              key: const Key('chapter-practice'),
              label: l.toPractice,
              icon: Icons.school_outlined,
              onPressed: practice,
            ),
          ],
        ],
      ),
    );
  }
}

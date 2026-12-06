import 'package:flutter/material.dart';

import '../l10n.dart';
import '../logic/lessons.dart';
import '../logic/questions.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'page.dart';
import 'training_screen.dart';

/// Урок перед задачами рубрики: закон, объяснение, пример, типичная ошибка.
class LessonScreen extends StatelessWidget {
  const LessonScreen({
    super.key,
    required this.category,
    this.thenPractice = true,
  });

  final Category category;

  /// После урока — к задачам (из списка рубрик) или просто назад (из задач).
  final bool thenPractice;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final lesson = lessons[category]!;
    Widget section(String title, String text, {Color? color}) => Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Glass(
        radius: 22,
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: font(14, 700, color: color ?? Palette.textDim)),
            const SizedBox(height: 6),
            Text(text, style: font(16, 500)),
          ],
        ),
      ),
    );
    return PageFrame(
      title: '${l.lesson} · ${l.t(lesson.title)}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Glass(
            highlight: true,
            child: Column(
              children: [
                Text(
                  l.t(lesson.title),
                  textAlign: TextAlign.center,
                  style: font(22, 800),
                ),
                const SizedBox(height: 10),
                Text(
                  l.t(lesson.law),
                  key: const Key('law'),
                  textAlign: TextAlign.center,
                  style: font(24, 800, color: Palette.accentLight),
                ),
              ],
            ),
          ),
          for (final p in lesson.body)
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Text(l.t(p), style: font(16, 500)),
            ),
          if (lesson.example.ru != '—') section(l.example, l.t(lesson.example)),
          if (lesson.mistake.ru != '—')
            section(l.mistake, l.t(lesson.mistake), color: Palette.amber),
          const SizedBox(height: 22),
          PrimaryButton(
            key: const Key('to-practice'),
            label: thenPractice ? l.toPractice : l.next,
            icon: Icons.arrow_forward_rounded,
            autofocus: true,
            onPressed: () {
              if (thenPractice) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => TrainingRunScreen(category: category),
                  ),
                );
              } else {
                Navigator.of(context).pop();
              }
            },
          ),
        ],
      ),
    );
  }
}

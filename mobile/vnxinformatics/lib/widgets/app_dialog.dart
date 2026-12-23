import 'package:flutter/material.dart';

import '../theme.dart';

/// Показать окно поверх экрана: фон за ним заметно темнее, чтобы вопрос
/// под окном не мешал читать.
Future<T?> showAppDialog<T>(BuildContext context, WidgetBuilder builder) =>
    showDialog<T>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.72),
      builder: builder,
    );

/// Окно с вопросом или сведениями. Непрозрачное и не шире 400: на
/// телевизоре и проекторе полупрозрачное стекло пропускало вопрос и
/// варианты сквозь себя, а кнопки растягивались во весь экран. Кнопки —
/// столбиком, чтобы пульт переходил между ними стрелкой вниз.
class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.title,
    required this.actions,
    this.text,
    this.top,
    this.below,
  });

  final String title;
  final String? text;

  /// Над заголовком (значок).
  final Widget? top;

  /// Под текстом (например, номер версии).
  final Widget? below;

  final List<Widget> actions;

  static const maxWidth = 400.0;

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: Colors.transparent,
    elevation: 0,
    insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: maxWidth),
      child: Container(
        key: const Key('app-dialog'),
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        decoration: BoxDecoration(
          color: Palette.dialog,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Palette.stroke),
          boxShadow: const [
            BoxShadow(color: Color(0x99000000), blurRadius: 40),
          ],
        ),
        // Текст прокручивается, кнопки всегда видны: на низком экране
        // телевизора (с отступами от краёв кадра) длинный текст не вылезет.
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (top != null) ...[
                      Center(child: top),
                      const SizedBox(height: 14),
                    ],
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: font(20, 800),
                    ),
                    if (text != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        text!,
                        textAlign: TextAlign.center,
                        style: font(15, 500, color: Palette.textDim),
                      ),
                    ],
                    if (below != null) ...[const SizedBox(height: 10), below!],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            for (var i = 0; i < actions.length; i++) ...[
              if (i > 0) const SizedBox(height: 10),
              actions[i],
            ],
          ],
        ),
      ),
    ),
  );
}

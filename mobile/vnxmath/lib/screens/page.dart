import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';

/// Каркас внутреннего экрана: фон, верхняя строка с кнопкой «назад»
/// (шеврон, как в iOS) и прокручиваемое содержимое не шире 560.
class PageFrame extends StatelessWidget {
  const PageFrame({
    super.key,
    required this.title,
    required this.child,
    this.onBack,
    this.trailing,
    this.backIcon = Icons.arrow_back_ios_new_rounded,
    this.maxWidth = 560,
  });

  final String title;
  final Widget child;
  final VoidCallback? onBack;
  final Widget? trailing;
  final IconData backIcon;

  /// Ширина содержимого: 560 для чтения, шире — для экрана ТВ.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuroraBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Row(
                  children: [
                    RoundIconButton(
                      key: const Key('back'),
                      icon: backIcon,
                      onPressed:
                          onBack ?? () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: font(17, 700),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    ?trailing,
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: maxWidth),
                      child: child,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

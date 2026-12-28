import 'package:flutter/material.dart';

import '../connect/connect.dart';
import '../device.dart';
import '../l10n.dart';
import '../language.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'language_screen.dart';
import 'page.dart';

/// Настройки. Здесь живут функции, которые по умолчанию скрыты с главного
/// экрана: vnxAIRconnect — игра с друзьями, где телефоны служат пультами.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    return PageFrame(
      title: l.settings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (connectAvailable)
            LinkCard(
              key: const Key('vnxconnect'),
              title: 'vnxAIRconnect',
              subtitle: l.connectHint,
              autofocus: true,
              highlight: true,
              leading: const Icon(
                Icons.connected_tv_rounded,
                color: Palette.accentLight,
                size: 30,
              ),
              // На телевизоре — игра с QR-кодом, на телефоне — вход в неё.
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      Device.isTv ? buildPartyScreen() : buildJoinScreen(),
                ),
              ),
            )
          else
            // Веб-версия (batmGAMES, в том числе на iPhone): этот телефон —
            // пульт игры, которую ведёт телевизор с приложением.
            LinkCard(
              key: const Key('vnxconnect-join'),
              title: 'vnxAIRconnect',
              subtitle: l.connectJoinHint,
              autofocus: true,
              highlight: true,
              leading: const Icon(
                Icons.smartphone_rounded,
                color: Palette.accentLight,
                size: 30,
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => buildJoinScreen()),
              ),
            ),
          // Язык — отдельный пункт со значком глобуса: его узнают на любом
          // языке, а в подписи рядом всегда есть «Language».
          if (LanguageScope.maybeOf(context) case final language?) ...[
            const SizedBox(height: 14),
            LinkCard(
              key: const Key('language'),
              title: l.languageTitle,
              subtitle: language.code == null
                  ? l.systemLanguage(
                      AppLanguage.names[AppLanguage.systemCode(
                        WidgetsBinding.instance.platformDispatcher.locales,
                      )]!,
                    )
                  : AppLanguage.names[language.code]!,
              leading: const Icon(
                Icons.language_rounded,
                color: Palette.accentLight,
                size: 30,
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const LanguageScreen()),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

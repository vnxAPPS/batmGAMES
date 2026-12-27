import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../connect/connect.dart';
import '../device.dart';
import '../games.dart';
import '../l10n.dart';
import '../language.dart';
import '../progress_scope.dart';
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
                color: Palette.mintLight,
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
            Glass(
              child: Text(
                l.connectWebOnly,
                key: const Key('vnxconnect-unavailable'),
                style: font(15, 500, color: Palette.textDim),
              ),
            ),
          // Достижения Play Games — только в приложении для Android и не на
          // телевизоре: там нет экрана достижений Google.
          if (!kIsWeb &&
              defaultTargetPlatform == TargetPlatform.android &&
              !Device.isTv) ...[
            const SizedBox(height: 14),
            LinkCard(
              key: const Key('achievements'),
              title: l.achievements,
              subtitle: l.achievementsHint,
              leading: const Icon(
                Icons.emoji_events_rounded,
                color: Palette.amber,
                size: 30,
              ),
              onTap: () async {
                final progress = ProgressScope.of(context);
                if (!playGames.signedIn.value && !await playGames.signIn()) {
                  return;
                }
                await playGames.sync(progress);
                await playGames.show();
              },
            ),
          ],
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
                color: Palette.mintLight,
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

import 'package:flutter/material.dart';

import '../connect/connect.dart';
import '../device.dart';
import '../l10n.dart';
import '../language.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'page.dart';

/// Настройки. Здесь живут функции, которые по умолчанию скрыты с главного
/// экрана: vnxCONNECT — игра с друзьями, где телефоны служат пультами.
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
              title: 'vnxCONNECT',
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
              title: 'vnxCONNECT',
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
          if (LanguageScope.maybeOf(context) case final language?) ...[
            const SizedBox(height: 26),
            Text(l.language, style: font(18, 800)),
            const SizedBox(height: 10),
            _LanguageTile(
              key: const Key('lang-system'),
              label: l.systemLanguage(
                AppLanguage.names[AppLanguage.systemCode(
                  WidgetsBinding.instance.platformDispatcher.locales,
                )]!,
              ),
              selected: language.code == null,
              onTap: () => language.choose(null),
            ),
            for (final code in AppLanguage.codes)
              _LanguageTile(
                key: Key('lang-$code'),
                label: AppLanguage.names[code]!,
                selected: language.code == code,
                onTap: () => language.choose(code),
              ),
          ],
        ],
      ),
    );
  }
}

/// Вариант языка: выбранный отмечен галочкой. Пульт ходит по ним стрелками.
class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: FocusRing(
      radius: 18,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Glass(
            radius: 18,
            highlight: selected,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(
              children: [
                Expanded(child: Text(label, style: font(16, 700))),
                if (selected)
                  const Icon(Icons.check_rounded, color: Palette.mint),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

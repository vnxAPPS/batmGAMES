import 'package:flutter/material.dart';

import '../connect/connect.dart';
import '../device.dart';
import '../l10n.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'page.dart';
import 'textbook_screen.dart';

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
            Glass(
              child: Text(
                l.connectWebOnly,
                key: const Key('vnxconnect-unavailable'),
                style: font(15, 500, color: Palette.textDim),
              ),
            ),
        ],
      ),
    );
  }
}

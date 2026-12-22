import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:vnx_connect/vnx_connect.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets/app_dialog.dart';
import '../widgets/common.dart';
import 'party_screen.dart' show partyLook;

/// Адрес экрана без «http://» и последней косой черты: так его набирают.
String shortAddress(String url) {
  var a = url.replaceFirst(RegExp(r'^https?://'), '');
  if (a.endsWith('/')) a = a.substring(0, a.length - 1);
  return a;
}

/// Маленькая кнопка в углу экрана на всю игру: адрес и значок QR. Нажать
/// можно пультом, мышкой или пальцем — откроется большой QR-код, и тот, кто
/// случайно вышел, вернётся в игру со своими очками.
class RejoinButton extends StatelessWidget {
  const RejoinButton({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    // На узком экране — только значок: рядом с заголовком адрес не влезет.
    final compact = MediaQuery.sizeOf(context).width < 600;
    return Tooltip(
      message: l.rejoinTitle,
      child: FocusRing(
        radius: 20,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            key: const Key('rejoin'),
            borderRadius: BorderRadius.circular(20),
            onTap: () =>
                showAppDialog<void>(context, (_) => RejoinDialog(url: url)),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: Palette.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Palette.stroke),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.qr_code_2_rounded,
                    size: 22,
                    color: Palette.accentLight,
                  ),
                  if (!compact) ...[
                    const SizedBox(width: 8),
                    Text(
                      shortAddress(url),
                      style: font(15, 700, color: Palette.textDim),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Большой QR-код посреди игры: вернуться или войти тем же именем.
class RejoinDialog extends StatelessWidget {
  const RejoinDialog({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final screen = MediaQuery.sizeOf(context);
    final wide = screen.width > screen.height;
    final side = math.max(
      150.0,
      math.min(320.0, (wide ? screen.height - 140 : screen.width - 120)),
    );
    final qr = Container(
      key: const Key('rejoin-qr'),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: QrView(data: qrAddress(url), size: side),
    );
    final text = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.rejoinTitle, style: font(22, 800)),
        const SizedBox(height: 10),
        Text(l.rejoinText, style: font(15, 500, color: Palette.textDim)),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerLeft,
          child: PartyAddress(
            key: const Key('rejoin-address'),
            url: shortAddress(url),
            look: partyLook,
          ),
        ),
        const SizedBox(height: 18),
        GhostButton(
          key: const Key('rejoin-close'),
          label: l.close,
          autofocus: true,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(22),
        constraints: BoxConstraints(maxWidth: wide ? 760 : 420),
        decoration: BoxDecoration(
          color: Palette.dialog,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Palette.stroke),
          boxShadow: const [
            BoxShadow(color: Color(0x99000000), blurRadius: 40),
          ],
        ),
        child: SingleChildScrollView(
          child: wide
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    qr,
                    const SizedBox(width: 24),
                    Flexible(child: text),
                  ],
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [qr, const SizedBox(height: 18), text],
                ),
        ),
      ),
    );
  }
}

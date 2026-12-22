import 'package:flutter/material.dart';

import '../l10n.dart';
import '../language.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'page.dart';

/// Выбор языка — отдельным экраном, как в системных настройках. Языки
/// названы на них самих (Русский, English, Türkçe): свой язык узнаешь, даже
/// если случайно переключился на незнакомый.
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = L10n.of(context);
    final language = LanguageScope.of(context);
    return PageFrame(
      title: l.languageTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _LanguageTile(
            key: const Key('lang-system'),
            label: l.systemLanguage(
              AppLanguage.names[AppLanguage.systemCode(
                WidgetsBinding.instance.platformDispatcher.locales,
              )]!,
            ),
            selected: language.code == null,
            autofocus: language.code == null,
            onTap: () => language.choose(null),
          ),
          for (final code in AppLanguage.codes)
            _LanguageTile(
              key: Key('lang-$code'),
              label: AppLanguage.names[code]!,
              selected: language.code == code,
              autofocus: language.code == code,
              onTap: () => language.choose(code),
            ),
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
    this.autofocus = false,
  });

  final String label;
  final bool selected;
  final bool autofocus;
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
          autofocus: autofocus,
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

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'device.dart';
import 'games.dart';
import 'host/host.dart';
import 'language.dart';
import 'progress.dart';
import 'progress_scope.dart';
import 'puzzles/levels.dart';
import 'screens/home_screen.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Device.init();
  // Телефон держим вертикально, телевизор — горизонтально.
  await SystemChrome.setPreferredOrientations(
    Device.isTv
        ? [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]
        : [DeviceOrientation.portraitUp],
  );
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  final prefs = await SharedPreferences.getInstance();
  final progress = Progress(prefs, levels.length);
  // В batmGAMES подтягиваем прогресс из облака Telegram; в приложении — ничего.
  await Host.instance.attach(progress);
  // Play Games (Android): достижения догоняют прогресс в фоне, запуск игры
  // этого не ждёт.
  unawaited(playGames.attach(progress));
  runApp(
    VnxMathApp(
      progress: progress,
      language: AppLanguage(prefs),
      tv: Device.isTv,
    ),
  );
}

class VnxMathApp extends StatelessWidget {
  const VnxMathApp({
    super.key,
    required this.progress,
    this.language,
    this.tv = false,
  });

  final Progress progress;

  /// Язык из ⚙ «Настроек»; `null` — всегда язык системы.
  final AppLanguage? language;

  /// Запуск на телевизоре: отступы от краёв кадра.
  final bool tv;

  /// Кнопка «ОК» пульта и кнопка A геймпада нажимают выбранную кнопку,
  /// как Enter на клавиатуре.
  static final shortcuts = <ShortcutActivator, Intent>{
    ...WidgetsApp.defaultShortcuts,
    const SingleActivator(LogicalKeyboardKey.select): const ActivateIntent(),
    const SingleActivator(LogicalKeyboardKey.gameButtonA):
        const ActivateIntent(),
  };

  @override
  Widget build(BuildContext context) {
    final language = this.language;
    final app = ListenableBuilder(
      listenable: language ?? ValueNotifier(null),
      builder: (context, _) => _app(language?.locale),
    );
    return ProgressScope(
      progress: progress,
      child: language == null
          ? app
          : LanguageScope(language: language, child: app),
    );
  }

  Widget _app(Locale? locale) => MaterialApp(
    title: 'vnxMATH',
    locale: locale,
    debugShowCheckedModeBanner: false,
    theme: buildTheme(),
    supportedLocales: const [Locale('en'), Locale('ru'), Locale('tr')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    shortcuts: shortcuts,
    navigatorObservers: [Host.instance.navigatorObserver],
    // Телевизор может обрезать края кадра: Google советует держать
    // кнопки и текст в 5% от краёв. Фон при этом идёт до самого края —
    // отступ добавляется к безопасной зоне, которую учитывают экраны.
    builder: tv
        ? (context, child) {
            final mq = MediaQuery.of(context);
            return MediaQuery(
              data: mq.copyWith(
                padding:
                    mq.padding +
                    const EdgeInsets.symmetric(horizontal: 48, vertical: 27),
              ),
              child: child!,
            );
          }
        : null,
    home: const HomeScreen(),
  );
}

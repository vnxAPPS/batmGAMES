import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Язык интерфейса — стандарт для всех игр серии. По умолчанию — как в
/// системе: русский для русского, английский для всех остальных (турецкий
/// — когда загадки будут переведены). В ⚙ «Настройках» язык можно выбрать вручную (например,
/// проверить турецкий на телефоне с русской системой); выбор хранится на
/// устройстве.
class AppLanguage extends ChangeNotifier {
  AppLanguage(this._prefs) : _code = _valid(_prefs.getString(_key));

  static const _key = 'language';

  /// Языки игры по порядку в настройках. Турецкий добавится вместе с
  /// переводом загадок.
  static const codes = ['ru', 'en'];

  /// Название языка на нём самом — так его узнают в любом интерфейсе.
  static const names = {'ru': 'Русский', 'en': 'English'};

  final SharedPreferences _prefs;
  String? _code;

  static String? _valid(String? code) => codes.contains(code) ? code : null;

  /// Выбранный вручную язык; `null` — как в системе.
  String? get code => _code;

  /// Для MaterialApp: `null` — язык системы.
  Locale? get locale => _code == null ? null : Locale(_code!);

  Future<void> choose(String? code) async {
    final next = _valid(code);
    if (next == _code) return;
    _code = next;
    notifyListeners();
    if (next == null) {
      await _prefs.remove(_key);
    } else {
      await _prefs.setString(_key, next);
    }
  }

  /// Язык системы по правилу серии: первый из предпочитаемых языков
  /// системы, который есть в игре; если ни одного — английский.
  static String systemCode(List<Locale> preferred) {
    for (final l in preferred) {
      if (codes.contains(l.languageCode)) return l.languageCode;
    }
    return 'en';
  }
}

/// Доступ к языку из любого экрана.
class LanguageScope extends InheritedNotifier<AppLanguage> {
  const LanguageScope({
    super.key,
    required AppLanguage language,
    required super.child,
  }) : super(notifier: language);

  static AppLanguage of(BuildContext context) => maybeOf(context)!;

  /// `null` — язык не настраивается (например, в части тестов).
  static AppLanguage? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LanguageScope>()?.notifier;
}

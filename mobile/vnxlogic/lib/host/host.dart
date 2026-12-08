/// Связь игры с площадкой, на которой она запущена.
///
/// В Google Play и App Store это обычное приложение: [Host] ничего не
/// делает, кроме вибрации. В вебе на batmGAMES (в том числе внутри Telegram)
/// он подключается к SDK площадки `window.batm`: прогресс уходит в облако
/// Telegram, работает системная кнопка «Назад», рекорд виден в профиле.
library;

export 'host_api.dart';
export 'host_stub.dart' if (dart.library.js_interop) 'host_web.dart';

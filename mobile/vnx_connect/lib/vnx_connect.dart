/// vnxAIRconnect: телевизор показывает задание, телефоны в том же Wi-Fi —
/// пульты. Телевизор сам поднимает маленький сервер, телефоны открывают его
/// страницу в браузере по QR-коду. Ничего не уходит в интернет.
///
/// Пакет использует `dart:io`, поэтому в веб-сборку игр его не подключают.
library;

export 'src/host.dart';
export 'src/lan_check.dart';
export 'src/qr_view.dart';
export 'src/room.dart';
export 'src/tv.dart';

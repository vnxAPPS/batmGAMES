import 'package:flutter/services.dart';

/// На чём запущена игра. Телевизор узнаём у системы: там экран горизонтальный,
/// управление пультом, а края кадра телевизор может обрезать.
class Device {
  Device._();

  static const _channel = MethodChannel('vnxinformatics/device');

  static bool isTv = false;

  static Future<void> init() async {
    isTv = await _call<bool>('isTv') ?? false;
  }

  /// Открыть системную камеру: она сама читает QR-код с экрана телевизора.
  /// `false` — камеру открыть не удалось (или это не Android).
  static Future<bool> openCamera() async =>
      await _call<bool>('openCamera') ?? false;

  /// Открыть адрес в браузере телефона.
  static Future<bool> openUrl(String url) async =>
      await _call<bool>('openUrl', {'url': url}) ?? false;

  static Future<T?> _call<T>(String method, [Object? args]) async {
    try {
      return await _channel.invokeMethod<T>(method, args);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}

import 'package:flutter/services.dart';

/// На чём запущена игра. Телевизор узнаём у системы: там экран горизонтальный,
/// управление пультом, а края кадра телевизор может обрезать.
class Device {
  Device._();

  static const _channel = MethodChannel('vnxlogic/device');

  static bool isTv = false;

  static Future<void> init() async {
    try {
      isTv = await _channel.invokeMethod<bool>('isTv') ?? false;
    } on MissingPluginException {
      isTv = false;
    } on PlatformException {
      isTv = false;
    }
  }
}

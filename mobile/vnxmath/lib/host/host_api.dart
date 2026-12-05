import 'package:flutter/widgets.dart';

import '../progress.dart';

/// Какой отклик дать пальцам.
enum Haptic {
  /// Нажатие цифры.
  selection,

  /// Верный ответ.
  correct,

  /// Неверный ответ.
  wrong,
}

/// Что игра ждёт от площадки.
abstract class GameHost {
  /// Запущена ли игра внутри batmGAMES.
  bool get embedded;

  /// Наблюдатель навигации: по нему кнопка «Назад» площадки понимает,
  /// закрыть экран или вернуться в каталог игр.
  NavigatorObserver get navigatorObserver;

  /// Подключает прогресс: подтягивает сохранённый в облаке и дальше
  /// сохраняет туда каждое изменение.
  Future<void> attach(Progress progress);

  void haptic(Haptic kind);
}

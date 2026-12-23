import 'package:flutter/widgets.dart';

import '../results.dart';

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

  /// Подключает результаты: подтягивает сохранённые в облаке и дальше
  /// сохраняет туда каждое изменение.
  Future<void> attach(Results results);

  void haptic(Haptic kind);

  /// Открыть ссылку вне игры: в Telegram — во внешнем браузере, в браузере —
  /// в новой вкладке. `false` — открыть нечем (в приложении не нужно).
  Future<bool> openLink(String url);
}

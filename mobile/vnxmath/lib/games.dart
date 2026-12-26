import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'progress.dart';

/// Достижения Play Games. Идентификаторы — из Play Console («Получить
/// ресурсы»); правила — в store/ACHIEVEMENTS.md. Достижения выводятся только
/// из прогресса на устройстве: решённые уровни и уровни с подсказкой.
abstract final class AchievementIds {
  static const firstStep = 'CgkIo_OR8fAYEAIQAQ';
  static const warmUp = 'CgkIo_OR8fAYEAIQAg';
  static const inTheGroove = 'CgkIo_OR8fAYEAIQAw';
  static const numberMaster = 'CgkIo_OR8fAYEAIQBA';
  static const onMyOwn = 'CgkIo_OR8fAYEAIQBQ';
  static const cleanSheet = 'CgkIo_OR8fAYEAIQBg';
}

/// Что сообщить Play Games: пошаговым — сколько шагов набрано (не больше
/// нужного), а когда порог взят — ещё и «открыть». Так достижение
/// откроется, даже если в консоли оно заведено не пошаговым.
typedef AchievementStep = ({String id, int steps, bool unlock});

List<AchievementStep> achievementSteps({
  required int solved,
  required int solvedWithoutHint,
  required int total,
}) {
  AchievementStep counted(String id, int have, int need) =>
      (id: id, steps: have < need ? have : need, unlock: have >= need);
  return [
    (id: AchievementIds.firstStep, steps: 0, unlock: solved >= 1),
    counted(AchievementIds.warmUp, solved, 10),
    counted(AchievementIds.inTheGroove, solved, 30),
    counted(AchievementIds.numberMaster, solved, total),
    counted(AchievementIds.onMyOwn, solvedWithoutHint, 10),
    (
      id: AchievementIds.cleanSheet,
      steps: 0,
      unlock: solved >= total && solvedWithoutHint >= total,
    ),
  ];
}

/// Шаги по текущему прогрессу.
List<AchievementStep> stepsFor(Progress p) {
  final solved = p.solvedLevels;
  return achievementSteps(
    solved: solved.length,
    solvedWithoutHint: solved.where((l) => !p.usedHint(l)).length,
    total: p.total,
  );
}

/// Связь с Play Games на Android. В вебе, на iOS и там, где сервисов Google
/// нет, все вызовы молча ничего не делают — игра от них не зависит.
class PlayGames {
  PlayGames({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel('vnxmath/games');

  final MethodChannel _channel;

  /// Игрок вошёл в Play Games (вход автоматический при запуске).
  final ValueNotifier<bool> signedIn = ValueNotifier(false);

  /// Что уже отправлено: одно и то же не шлём дважды за запуск.
  final Map<String, (int, bool)> _sent = {};

  Future<bool> _call(String method, [Map<String, Object?>? args]) async {
    try {
      return await _channel.invokeMethod<bool>(method, args) ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// Проверить вход и, если он есть, догнать достижения по прогрессу —
  /// в том числе уровни, решённые до появления Play Games в игре.
  Future<void> attach(Progress progress) async {
    signedIn.value = await _call('signedIn');
    progress.addListener(() => sync(progress));
    await sync(progress);
  }

  Future<void> sync(Progress progress) async {
    if (!signedIn.value) return;
    for (final s in stepsFor(progress)) {
      final last = _sent[s.id];
      if (last != null && last.$1 >= s.steps && (last.$2 || !s.unlock)) {
        continue;
      }
      if (s.steps > 0) await _call('setSteps', {'id': s.id, 'steps': s.steps});
      if (s.unlock) await _call('unlock', {'id': s.id});
      _sent[s.id] = (s.steps, s.unlock);
    }
  }

  /// Войти вручную (если автоматический вход не прошёл).
  Future<bool> signIn() async {
    signedIn.value = await _call('signIn');
    return signedIn.value;
  }

  /// Экран достижений Play Games.
  Future<bool> show() => _call('show');
}

/// Одна связь на всё приложение. Тесты подставляют свою.
PlayGames playGames = PlayGames();

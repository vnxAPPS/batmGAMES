import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../progress.dart';
import 'host_api.dart';

/// Android, iOS и тесты: обычное приложение, без площадки.
class Host implements GameHost {
  Host._();

  static final GameHost instance = Host._();

  @override
  bool get embedded => false;

  @override
  final NavigatorObserver navigatorObserver = NavigatorObserver();

  @override
  Future<void> attach(Progress progress) async {}

  @override
  void haptic(Haptic kind) {
    switch (kind) {
      case Haptic.selection:
        HapticFeedback.selectionClick();
      case Haptic.correct:
        HapticFeedback.mediumImpact();
      case Haptic.wrong:
        HapticFeedback.heavyImpact();
    }
  }
}

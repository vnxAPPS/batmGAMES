import 'dart:convert';
import 'dart:js_interop';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../progress.dart';
import 'host_api.dart';

// ── window.batm (docs/_platform/batm.js) ───────────────────────────

@JS('batm')
external _Batm? get _batm;

extension type _Batm._(JSObject _) implements JSObject {
  external _Store get store;
  external _Records get records;
  external _Back get back;
  external void haptic(String type);
}

extension type _Store._(JSObject _) implements JSObject {
  external JSAny? get(String key, [JSAny? fallback]);
  external JSAny? set(String key, JSAny? value);
  external JSFunction onChange(JSFunction listener);
  external void flush();
}

extension type _Records._(JSObject _) implements JSObject {
  external bool save(String slug, num score, [JSAny? meta]);
}

extension type _Back._(JSObject _) implements JSObject {
  external JSFunction show(JSFunction handler);
}

@JS('location')
external _Location get _location;

extension type _Location._(JSObject _) implements JSObject {
  external set href(String value);
}

// ── The host ───────────────────────────────────────────────────────

/// Веб: на batmGAMES подключаемся к SDK площадки, без неё — как приложение.
class Host implements GameHost {
  Host._();

  static final GameHost instance = Host._();

  static const slug = 'vnxmath';
  static const progressKey = 'progress';

  /// Каталог batmGAMES относительно сборки (docs/vnxmath/play/).
  static const catalog = '../../';

  @override
  bool get embedded => _batm != null;

  @override
  final NavigatorObserver navigatorObserver = NavigatorObserver();

  String? _lastSaved;

  @override
  Future<void> attach(Progress progress) async {
    final batm = _batm;
    if (batm == null) return;

    // Кнопка «Назад» Telegram: закрыть экран или диалог, а с главного
    // экрана — вернуться в каталог игр.
    batm.back.show(_onBack.toJS);

    await _pull(batm, progress);
    progress.addListener(() => _push(batm, progress));
    // Облако подтягивается после старта; что пришло позже — тоже вливаем.
    batm.store.onChange(
      ((JSArray<JSString> keys) {
        if (keys.toDart.any((k) => k.toDart == progressKey)) _pull(batm, progress);
      }).toJS,
    );
    _push(batm, progress);
  }

  void _onBack() {
    final nav = navigatorObserver.navigator;
    if (nav != null && nav.canPop()) {
      nav.maybePop();
    } else {
      _batm?.store.flush();
      _location.href = Uri.base.resolve(catalog).toString();
    }
  }

  Future<void> _pull(_Batm batm, Progress progress) async {
    final saved = batm.store.get(progressKey)?.dartify();
    if (saved is! Map) return;
    List<int> ints(Object? v) => [
          if (v is List)
            for (final e in v)
              if (e is num) e.toInt(),
        ];
    await progress.merge(ints(saved['solved']), ints(saved['hinted']));
  }

  void _push(_Batm batm, Progress progress) {
    final data = {
      'solved': progress.solvedLevels,
      'hinted': progress.hintedLevels,
      'total': progress.total,
    };
    final json = jsonEncode(data);
    if (json == _lastSaved) return;
    _lastSaved = json;
    batm.store.set(progressKey, data.jsify());
    if (progress.solvedCount > 0) {
      batm.records.save(slug, progress.solvedCount, {'total': progress.total}.jsify());
    }
  }

  @override
  void haptic(Haptic kind) {
    final batm = _batm;
    if (batm == null) {
      switch (kind) {
        case Haptic.selection:
          HapticFeedback.selectionClick();
        case Haptic.correct:
          HapticFeedback.mediumImpact();
        case Haptic.wrong:
          HapticFeedback.heavyImpact();
      }
      return;
    }
    batm.haptic(switch (kind) {
      Haptic.selection => 'selection',
      Haptic.correct => 'success',
      Haptic.wrong => 'error',
    });
  }
}

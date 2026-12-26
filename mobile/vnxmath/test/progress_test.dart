import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnxmath/host/host.dart';
import 'package:vnxmath/progress.dart';

Future<Progress> _progress([Map<String, Object> initial = const {}]) async {
  SharedPreferences.setMockInitialValues(initial);
  return Progress(await SharedPreferences.getInstance(), 60);
}

void main() {
  group('Progress.merge — прогресс из облака batmGAMES', () {
    test('объединяет решённые уровни и сохраняет их', () async {
      final p = await _progress({'solved': ['0', '1']});
      var notified = 0;
      p.addListener(() => notified++);

      expect(await p.merge([1, 2, 5], [2]), isTrue);
      expect(p.solvedLevels, [0, 1, 2, 5]);
      expect(p.hintedLevels, [2]);
      expect(notified, 1);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getStringList('solved')!.toSet(), {'0', '1', '2', '5'});
      expect(prefs.getStringList('hinted'), ['2']);
    });

    test('ничего нового — ничего не меняет', () async {
      final p = await _progress({'solved': ['0', '1']});
      var notified = 0;
      p.addListener(() => notified++);
      expect(await p.merge([0, 1], []), isFalse);
      expect(notified, 0);
    });

    test('номера вне игры отбрасываются', () async {
      final p = await _progress();
      expect(await p.merge([-1, 60, 999], [70]), isFalse);
      expect(p.solvedCount, 0);
    });

    test('после слияния открываются следующие уровни', () async {
      final p = await _progress();
      await p.merge([0, 1, 2], []);
      expect(p.firstUnsolved, 3);
      expect(p.isUnlocked(3), isTrue);
      expect(p.isUnlocked(4), isFalse);
    });
  });

  group('Host вне batmGAMES (Android, iOS, тесты)', () {
    test('не встроен и ничего не трогает', () async {
      final p = await _progress({'solved': ['0']});
      expect(Host.instance.embedded, isFalse);
      await Host.instance.attach(p);
      expect(p.solvedLevels, [0]);
    });

    test('вибрация работает без площадки', () {
      TestWidgetsFlutterBinding.ensureInitialized();
      for (final kind in Haptic.values) {
        Host.instance.haptic(kind);
      }
    });
  });

  test('загадка дня: раз в день, серия дней подряд', () async {
    final p = await _progress();
    expect(p.dailyDone(10), isFalse);
    expect(p.streakOn(10), 0);
    await p.recordDaily(10, right: true);
    expect(p.dailyDone(10), isTrue);
    expect(p.streakOn(10), 1);
    // Второй раз за день не считается.
    await p.recordDaily(10, right: false);
    expect(p.dailyRight, isTrue);
    await p.recordDaily(11, right: true);
    expect(p.streakOn(11), 2);
    // Назавтра серия ещё видна, через день — прервалась.
    expect(p.streakOn(12), 2);
    expect(p.streakOn(13), 0);
    await p.recordDaily(13, right: true);
    expect(p.streakOn(13), 1);
    await p.recordDaily(14, right: false);
    expect(p.streakOn(14), 0);
    // Сохраняется на устройстве.
    final again = Progress(await SharedPreferences.getInstance(), 100);
    expect(again.dailyDone(14), isTrue);
    expect(again.dailyRight, isFalse);
  });
}

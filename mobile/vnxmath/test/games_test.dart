import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vnxmath/games.dart';
import 'package:vnxmath/progress.dart';
import 'package:vnxmath/puzzles/levels.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Map<String, AchievementStep> byId(List<AchievementStep> steps) => {
    for (final s in steps) s.id: s,
  };

  test('achievements follow solved levels and hints', () {
    var s = byId(achievementSteps(solved: 0, solvedWithoutHint: 0, total: 60));
    expect(s.values.where((a) => a.unlock), isEmpty);

    s = byId(achievementSteps(solved: 1, solvedWithoutHint: 0, total: 60));
    expect(s[AchievementIds.firstStep]!.unlock, isTrue);
    expect(s[AchievementIds.warmUp]!.steps, 1);
    expect(s[AchievementIds.onMyOwn]!.steps, 0);

    s = byId(achievementSteps(solved: 12, solvedWithoutHint: 10, total: 60));
    expect(s[AchievementIds.warmUp], (
      id: AchievementIds.warmUp,
      steps: 10,
      unlock: true,
    ));
    expect(s[AchievementIds.inTheGroove]!.steps, 12);
    expect(s[AchievementIds.onMyOwn]!.unlock, isTrue);
    expect(s[AchievementIds.cleanSheet]!.unlock, isFalse);

    s = byId(achievementSteps(solved: 60, solvedWithoutHint: 59, total: 60));
    expect(s[AchievementIds.numberMaster]!.unlock, isTrue);
    expect(s[AchievementIds.cleanSheet]!.unlock, isFalse, reason: 'one hint');

    s = byId(achievementSteps(solved: 60, solvedWithoutHint: 60, total: 60));
    expect(s[AchievementIds.cleanSheet]!.unlock, isTrue);
  });

  test('six achievements, ids from Play Console, all distinct', () {
    final ids = achievementSteps(
      solved: 0,
      solvedWithoutHint: 0,
      total: 60,
    ).map((s) => s.id).toSet();
    expect(ids, hasLength(6));
    expect(ids.every((id) => id.startsWith('CgkIo_OR8fAYEAIQ')), isTrue);
  });

  test(
    'progress is synced only when signed in, and only what changed',
    () async {
      SharedPreferences.setMockInitialValues({});
      final progress = Progress(
        await SharedPreferences.getInstance(),
        levels.length,
      );
      const channel = MethodChannel('test/games');
      final calls = <String>[];
      var signed = false;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add('${call.method} ${call.arguments ?? ''}'.trim());
            return call.method == 'signedIn' ? signed : true;
          });
      final games = PlayGames(channel: channel);
      await games.attach(progress);
      await progress.markSolved(0);
      await Future<void>.delayed(Duration.zero);
      expect(calls, ['signedIn'], reason: 'not signed in: nothing sent');

      signed = true;
      calls.clear();
      await games.attach(progress);
      expect(calls, contains('unlock {id: ${AchievementIds.firstStep}}'));
      expect(
        calls,
        contains('setSteps {id: ${AchievementIds.warmUp}, steps: 1}'),
      );
      calls.clear();
      await games.sync(progress);
      expect(calls, isEmpty, reason: 'nothing new to send');
      await progress.markSolved(1);
      await games.sync(progress);
      expect(
        calls,
        contains('setSteps {id: ${AchievementIds.warmUp}, steps: 2}'),
      );
    },
  );

  test('without Play Games on the device every call is a quiet no', () async {
    final games = PlayGames(channel: const MethodChannel('test/none'));
    expect(await games.show(), isFalse);
    expect(await games.signIn(), isFalse);
  });
}

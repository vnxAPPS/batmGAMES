import 'package:flutter_test/flutter_test.dart';
import 'package:vnxinformatics/l10n.dart';
import 'package:vnxinformatics/logic/core.dart';

void main() {
  test('«О приложении» names the version and the build in three languages', () {
    expect(
      const L10n(Lang.ru).versionLine('0.7.2', '495900'),
      'Версия 0.7.2 · сборка 495900',
    );
    expect(
      const L10n(Lang.en).versionLine('0.7.2', '495900'),
      'Version 0.7.2 · build 495900',
    );
    expect(
      const L10n(Lang.tr).versionLine('0.7.2', '495900'),
      'Sürüm 0.7.2 · derleme 495900',
    );
    expect(const L10n(Lang.ru).versionLine('0.7.2', ''), 'Версия 0.7.2');
  });
}

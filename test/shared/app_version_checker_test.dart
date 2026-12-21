import 'package:flutter_test/flutter_test.dart';

import 'package:bernovich/shared/index.dart';

void main() {
  setUp(AppVersionChecker.resetSession);

  group('AppVersionChecker', () {
    test('compares semver correctly and ignores empty or invalid values', () {
      expect(AppVersionChecker.isUpdateAvailable('1.1.0', '1.2.0'), isTrue);
      expect(AppVersionChecker.isUpdateAvailable('1.1.0', '1.1.1'), isTrue);
      expect(AppVersionChecker.isUpdateAvailable('1.1.0+27', '1.1.1'), isTrue);
      expect(AppVersionChecker.isUpdateAvailable('1.1.0', '1.1.0'), isFalse);
      expect(AppVersionChecker.isUpdateAvailable('1.1.0', '1.0.17'), isFalse);
      expect(AppVersionChecker.isUpdateAvailable('1.1.0', ''), isFalse);
      expect(AppVersionChecker.isUpdateAvailable('1.1.0', null), isFalse);
      expect(AppVersionChecker.isUpdateAvailable('bad', '1.2.0'), isFalse);
    });

    test('prompts at most once per session', () {
      expect(AppVersionChecker.shouldPromptUpdate('1.1.0', '1.2.0'), isTrue);
      expect(AppVersionChecker.shouldPromptUpdate('1.1.0', '1.2.0'), isFalse);
    });
  });
}

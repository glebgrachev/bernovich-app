/// Semantic version comparison and once-per-session update prompt guard.
class AppVersionChecker {
  AppVersionChecker._();

  static bool _promptedThisSession = false;

  /// Returns `true` only if [latestVersion] is a valid semver strictly greater
  /// than [currentVersion].
  static bool isUpdateAvailable(String? currentVersion, String? latestVersion) {
    final current = _parse(currentVersion);
    final latest = _parse(latestVersion);
    if (current == null || latest == null) return false;
    for (var i = 0; i < 3; i++) {
      if (latest[i] != current[i]) {
        return latest[i] > current[i];
      }
    }
    return false;
  }

  /// Returns `true` at most once per app session when a newer version exists.
  static bool shouldPromptUpdate(String? currentVersion, String? latestVersion) {
    if (_promptedThisSession) return false;
    if (!isUpdateAvailable(currentVersion, latestVersion)) return false;
    _promptedThisSession = true;
    return true;
  }

  /// Resets the per-session flag (for unit tests).
  static void resetSession() => _promptedThisSession = false;

  static List<int>? _parse(String? raw) {
    if (raw == null) return null;
    final cleaned = raw.trim().split('+').first.split('-').first;
    if (cleaned.isEmpty) return null;
    final parts = cleaned.split('.');
    final nums = <int>[];
    for (var i = 0; i < 3; i++) {
      if (i >= parts.length) {
        nums.add(0);
        continue;
      }
      final parsed = int.tryParse(parts[i]);
      if (parsed == null || parsed < 0) return null;
      nums.add(parsed);
    }
    return nums;
  }
}

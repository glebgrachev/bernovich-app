/// Lightweight in-memory Future memoization cache with TTL for read-only lookups.
///
/// Prevents repeated identical Supabase queries when `FutureBuilder` widgets
/// rebuild across frames or nested list items.
class AppQueryCache {
  AppQueryCache._();

  static final AppQueryCache instance = AppQueryCache._();

  final Map<String, _CacheEntry<dynamic>> _entries = {};

  /// Returns a cached [Future] for [key] if still valid within [ttl],
  /// otherwise executes [loader] and caches the resulting [Future].
  ///
  /// Failed futures are evicted automatically so the next call retries.
  Future<T> getOrFetch<T>(
    String key,
    Future<T> Function() loader, {
    Duration ttl = const Duration(minutes: 5),
    DateTime Function()? now,
  }) {
    final clock = now ?? DateTime.now;
    final currentTime = clock();
    final existing = _entries[key];
    if (existing != null && existing.expiresAt.isAfter(currentTime)) {
      return existing.future as Future<T>;
    }

    final future = loader().catchError((Object error, StackTrace stackTrace) {
      _entries.remove(key);
      Error.throwWithStackTrace(error, stackTrace);
    });
    _entries[key] = _CacheEntry<T>(
      future: future,
      expiresAt: currentTime.add(ttl),
    );
    return future;
  }

  /// Invalidates a single cached entry by [key].
  void invalidate(String key) => _entries.remove(key);

  /// Invalidates all cached entries whose key starts with [prefix].
  void invalidatePrefix(String prefix) {
    _entries.removeWhere((k, _) => k.startsWith(prefix));
  }

  /// Clears all cached futures.
  void clear() => _entries.clear();
}

class _CacheEntry<T> {
  const _CacheEntry({required this.future, required this.expiresAt});

  final Future<T> future;
  final DateTime expiresAt;
}

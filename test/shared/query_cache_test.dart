import 'package:flutter_test/flutter_test.dart';

import 'package:bernovich/shared/index.dart';

void main() {
  group('AppQueryCache', () {
    final cache = AppQueryCache.instance;

    setUp(cache.clear);

    test('memoizes in-flight and completed futures within TTL', () async {
      var calls = 0;
      var currentTime = DateTime(2026, 1, 1, 12, 0, 0);

      Future<int> loader() async {
        calls++;
        return 42;
      }

      final first = await cache.getOrFetch(
        'k1',
        loader,
        ttl: const Duration(minutes: 5),
        now: () => currentTime,
      );
      final second = await cache.getOrFetch(
        'k1',
        loader,
        ttl: const Duration(minutes: 5),
        now: () => currentTime.add(const Duration(minutes: 2)),
      );
      expect(first, 42);
      expect(second, 42);
      expect(calls, 1);

      currentTime = currentTime.add(const Duration(minutes: 6));
      final third = await cache.getOrFetch(
        'k1',
        loader,
        ttl: const Duration(minutes: 5),
        now: () => currentTime,
      );
      expect(third, 42);
      expect(calls, 2);
    });

    test('evicts failed futures so next call retries', () async {
      var calls = 0;
      await expectLater(
        cache.getOrFetch('fail', () async {
          calls++;
          throw Exception('network');
        }),
        throwsException,
      );

      final recovered = await cache.getOrFetch('fail', () async {
        calls++;
        return 'ok';
      });
      expect(recovered, 'ok');
      expect(calls, 2);
    });
  });

  group('PriceFormatter', () {
    test('formats RU and BYN amounts cleanly', () {
      expect(
        PriceFormatter.format(10.0, countryIso: 'RU', rubRate: 28.5),
        '285 ₽',
      );
      expect(PriceFormatter.format(19.5, countryIso: 'BY'), '19.50 BYN');
      expect(PriceFormatter.format(20.0, countryIso: 'BY'), '20 BYN');
    });
  });
}

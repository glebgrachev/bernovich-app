import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bernovich/entities/index.dart';
import 'package:bernovich/features/index.dart';

void main() {
  final activePromo = PromocodeEntity(
    id: 1,
    code: 'SPRING15',
    discountPercent: 15,
    dateStart: DateTime(2025, 1, 1),
    dateEnd: DateTime(2027, 1, 1),
    usedBy: const ['used_user'],
  );

  group('PromocodeCubit', () {
    blocTest<PromocodeCubit, PromocodeState>(
      'applies valid promocode for eligible user',
      build: PromocodeCubit.new,
      act: (cubit) => cubit.apply(
        activePromo,
        userId: 'fresh_user',
        now: DateTime(2026, 6, 1),
      ),
      expect: () => [PromocodeState(appliedPromocode: activePromo)],
    );

    blocTest<PromocodeCubit, PromocodeState>(
      'rejects promocode already used by user',
      build: PromocodeCubit.new,
      act: (cubit) => cubit.apply(
        activePromo,
        userId: 'used_user',
        now: DateTime(2026, 6, 1),
      ),
      expect: () => [
        const PromocodeState(
          errorMessage: 'Промокод недействителен или уже использован',
        ),
      ],
    );

    blocTest<PromocodeCubit, PromocodeState>(
      'clears applied promocode',
      build: PromocodeCubit.new,
      seed: () => PromocodeState(appliedPromocode: activePromo),
      act: (cubit) => cubit.clear(),
      expect: () => [const PromocodeState()],
    );
  });
}

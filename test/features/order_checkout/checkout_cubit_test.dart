import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bernovich/entities/index.dart';
import 'package:bernovich/features/index.dart';

void main() {
  const courierRule = DeliveryRuleEntity(
    id: 1,
    deliveryType: 'courier',
    countryIso: 'BY',
    currencyCode: 'BYN',
    basePriceRegular: 12.0,
    freeShippingRegular: 120.0,
    basePricePro: 8.0,
    freeShippingPro: 90.0,
  );

  group('CheckoutCubit', () {
    blocTest<CheckoutCubit, CheckoutState>(
      'computes delivery, promo discount, and capped bonus deduction',
      build: CheckoutCubit.new,
      act: (cubit) {
        cubit.setSubtotal(subtotal: 100.0, isPro: false);
        cubit.selectDeliveryRule(courierRule);
        cubit.applyPromoDiscount(15.0);
        cubit.applyBonusDeduction(20.0);
      },
      verify: (cubit) {
        expect(cubit.state.deliveryCost, 12.0);
        expect(cubit.state.totalToPay, 77.0);
      },
    );

    blocTest<CheckoutCubit, CheckoutState>(
      'grants free shipping when subtotal meets threshold for PRO user',
      build: CheckoutCubit.new,
      act: (cubit) {
        cubit.selectDeliveryRule(courierRule);
        cubit.setSubtotal(subtotal: 95.0, isPro: true);
      },
      verify: (cubit) {
        expect(cubit.state.deliveryCost, 0.0);
        expect(cubit.state.totalToPay, 95.0);
      },
    );
  });
}

import 'package:flutter_bloc/flutter_bloc.dart';

import '/entities/index.dart';

import 'checkout_state.dart';

/// Coordinates delivery fee calculation, promo discount, and bonus deductions.
class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit() : super(const CheckoutState());

  void setSubtotal({required double subtotal, required bool isPro}) {
    final nextDelivery = state.selectedRule?.calculateCost(
          orderSubtotal: subtotal,
          isPro: isPro,
        ) ??
        state.deliveryCost;
    emit(state.copyWith(
      subtotal: subtotal < 0 ? 0.0 : subtotal,
      isPro: isPro,
      deliveryCost: nextDelivery,
    ));
  }

  void selectDeliveryRule(DeliveryRuleEntity rule) {
    final cost = rule.calculateCost(
      orderSubtotal: state.subtotal,
      isPro: state.isPro,
    );
    emit(state.copyWith(selectedRule: rule, deliveryCost: cost));
  }

  void applyPromoDiscount(double discountAmount) {
    final safeDiscount = discountAmount.clamp(0.0, state.subtotal);
    emit(state.copyWith(promoDiscount: safeDiscount));
  }

  void applyBonusDeduction(double bonusAmount) {
    final maxAllowed = (state.subtotal - state.promoDiscount).clamp(0.0, state.subtotal);
    emit(state.copyWith(bonusDeduction: bonusAmount.clamp(0.0, maxAllowed)));
  }

  void reset() {
    emit(const CheckoutState());
  }
}

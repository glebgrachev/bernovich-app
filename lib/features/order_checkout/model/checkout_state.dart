import 'package:equatable/equatable.dart';

import '/entities/index.dart';

/// Immutable checkout totals state managed by [CheckoutCubit].
class CheckoutState extends Equatable {
  const CheckoutState({
    this.subtotal = 0.0,
    this.deliveryCost = 0.0,
    this.promoDiscount = 0.0,
    this.bonusDeduction = 0.0,
    this.selectedRule,
    this.isPro = false,
  });

  final double subtotal;
  final double deliveryCost;
  final double promoDiscount;
  final double bonusDeduction;
  final DeliveryRuleEntity? selectedRule;
  final bool isPro;

  double get totalToPay {
    final discounted = (subtotal - promoDiscount - bonusDeduction).clamp(0.0, double.infinity);
    return discounted + deliveryCost;
  }

  CheckoutState copyWith({
    double? subtotal,
    double? deliveryCost,
    double? promoDiscount,
    double? bonusDeduction,
    DeliveryRuleEntity? selectedRule,
    bool? isPro,
  }) {
    return CheckoutState(
      subtotal: subtotal ?? this.subtotal,
      deliveryCost: deliveryCost ?? this.deliveryCost,
      promoDiscount: promoDiscount ?? this.promoDiscount,
      bonusDeduction: bonusDeduction ?? this.bonusDeduction,
      selectedRule: selectedRule ?? this.selectedRule,
      isPro: isPro ?? this.isPro,
    );
  }

  @override
  List<Object?> get props => [
        subtotal,
        deliveryCost,
        promoDiscount,
        bonusDeduction,
        selectedRule,
        isPro,
      ];
}

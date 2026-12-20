import 'package:equatable/equatable.dart';

/// Immutable domain model for delivery pricing rules.
class DeliveryRuleEntity extends Equatable {
  const DeliveryRuleEntity({
    required this.id,
    required this.deliveryType,
    required this.countryIso,
    required this.currencyCode,
    required this.basePriceRegular,
    this.freeShippingRegular,
    this.basePricePro,
    this.freeShippingPro,
    this.forMinsk = false,
    this.isDefault = false,
  });

  final int id;
  final String deliveryType;
  final String countryIso;
  final String currencyCode;
  final double basePriceRegular;
  final double? freeShippingRegular;
  final double? basePricePro;
  final double? freeShippingPro;
  final bool forMinsk;
  final bool isDefault;

  /// Computes delivery fee for [orderSubtotal] and [isPro] status.
  double calculateCost({
    required double orderSubtotal,
    required bool isPro,
  }) {
    final freeThreshold = isPro ? freeShippingPro : freeShippingRegular;
    if (freeThreshold != null && orderSubtotal >= freeThreshold) {
      return 0.0;
    }
    return isPro ? (basePricePro ?? basePriceRegular) : basePriceRegular;
  }

  @override
  List<Object?> get props => [
        id,
        deliveryType,
        countryIso,
        currencyCode,
        basePriceRegular,
        freeShippingRegular,
        basePricePro,
        freeShippingPro,
        forMinsk,
        isDefault,
      ];
}

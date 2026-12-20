import 'package:equatable/equatable.dart';

/// Immutable domain summary of the user's shopping cart and available bonuses.
class CartSummaryEntity extends Equatable {
  const CartSummaryEntity({
    this.itemsCount = 0,
    this.totalQuantity = 0.0,
    this.giftQuantity = 0.0,
    this.availableGiftsCount = 0.0,
    this.totalSumByn = 0.0,
    this.totalSumRub = 0.0,
    this.totalProByn = 0.0,
    this.totalProRub = 0.0,
    this.userBonuses = 0,
    this.maxIskra = 0,
    this.isPro = false,
    this.countryIso = 'BY',
  });

  final int itemsCount;
  final double totalQuantity;
  final double giftQuantity;
  final double availableGiftsCount;
  final double totalSumByn;
  final double totalSumRub;
  final double totalProByn;
  final double totalProRub;
  final int userBonuses;
  final int maxIskra;
  final bool isPro;
  final String countryIso;

  bool get isEmpty => itemsCount <= 0;

  double effectiveTotal(bool useRub) {
    if (isPro) {
      return useRub ? totalProRub : totalProByn;
    }
    return useRub ? totalSumRub : totalSumByn;
  }

  @override
  List<Object?> get props => [
        itemsCount,
        totalQuantity,
        giftQuantity,
        availableGiftsCount,
        totalSumByn,
        totalSumRub,
        totalProByn,
        totalProRub,
        userBonuses,
        maxIskra,
        isPro,
        countryIso,
      ];
}

import '/backend/supabase/supabase.dart';

import '../model/cart_summary_entity.dart';

/// Cart read repository encapsulating Supabase `cart_summary` queries.
class CartRepository {
  const CartRepository();

  /// Loads cart summary for [userId] (Firebase UID or guest UID).
  Future<CartSummaryEntity> fetchSummary(String userId) async {
    if (userId.isEmpty) return const CartSummaryEntity();
    final rows = await CartSummaryTable().querySingleRow(
      queryFn: (q) => q.eqOrNull('user_id', userId),
    );
    final row = rows.firstOrNull;
    if (row == null) return const CartSummaryEntity();
    return CartSummaryEntity(
      itemsCount: row.itemsCount ?? 0,
      totalQuantity: row.totalQuantity ?? 0.0,
      giftQuantity: row.giftQuantity ?? 0.0,
      availableGiftsCount: row.availableGiftsCount ?? 0.0,
      totalSumByn: row.totalSumByn ?? 0.0,
      totalSumRub: row.totalSumRub ?? 0.0,
      totalProByn: row.totalProByn ?? 0.0,
      totalProRub: row.totalProRub ?? 0.0,
      userBonuses: row.userBonuses ?? 0,
      maxIskra: row.maxIskra ?? 0,
      isPro: row.pro ?? false,
      countryIso: row.countryIso ?? 'BY',
    );
  }
}

import '../database.dart';

class CartSummaryTable extends SupabaseTable<CartSummaryRow> {
  @override
  String get tableName => 'cart_summary';

  @override
  CartSummaryRow createRow(Map<String, dynamic> data) => CartSummaryRow(data);
}

class CartSummaryRow extends SupabaseDataRow {
  CartSummaryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CartSummaryTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  bool? get pro => getField<bool>('pro');
  set pro(bool? value) => setField<bool>('pro', value);

  String? get countryIso => getField<String>('country_iso');
  set countryIso(String? value) => setField<String>('country_iso', value);

  int? get itemsCount => getField<int>('items_count');
  set itemsCount(int? value) => setField<int>('items_count', value);

  double? get totalQuantity => getField<double>('total_quantity');
  set totalQuantity(double? value) => setField<double>('total_quantity', value);

  double? get promotionalQuantity => getField<double>('promotional_quantity');
  set promotionalQuantity(double? value) =>
      setField<double>('promotional_quantity', value);

  double? get giftQuantity => getField<double>('gift_quantity');
  set giftQuantity(double? value) => setField<double>('gift_quantity', value);

  double? get availableGiftsCount => getField<double>('available_gifts_count');
  set availableGiftsCount(double? value) =>
      setField<double>('available_gifts_count', value);

  double? get totalSumByn => getField<double>('total_sum_byn');
  set totalSumByn(double? value) => setField<double>('total_sum_byn', value);

  double? get totalSumRub => getField<double>('total_sum_rub');
  set totalSumRub(double? value) => setField<double>('total_sum_rub', value);

  double? get totalFullByn => getField<double>('total_full_byn');
  set totalFullByn(double? value) => setField<double>('total_full_byn', value);

  double? get totalFullRub => getField<double>('total_full_rub');
  set totalFullRub(double? value) => setField<double>('total_full_rub', value);

  double? get discountByn => getField<double>('discount_byn');
  set discountByn(double? value) => setField<double>('discount_byn', value);

  double? get discountRub => getField<double>('discount_rub');
  set discountRub(double? value) => setField<double>('discount_rub', value);

  double? get totalProByn => getField<double>('total_pro_byn');
  set totalProByn(double? value) => setField<double>('total_pro_byn', value);

  double? get totalProRub => getField<double>('total_pro_rub');
  set totalProRub(double? value) => setField<double>('total_pro_rub', value);

  double? get discountProByn => getField<double>('discount_pro_byn');
  set discountProByn(double? value) =>
      setField<double>('discount_pro_byn', value);

  double? get discountProRub => getField<double>('discount_pro_rub');
  set discountProRub(double? value) =>
      setField<double>('discount_pro_rub', value);

  int? get userBonuses => getField<int>('user_bonuses');
  set userBonuses(int? value) => setField<int>('user_bonuses', value);

  int? get maxIskra => getField<int>('max_iskra');
  set maxIskra(int? value) => setField<int>('max_iskra', value);

  double? get maxIskraByn => getField<double>('max_iskra_byn');
  set maxIskraByn(double? value) => setField<double>('max_iskra_byn', value);

  double? get maxIskraRub => getField<double>('max_iskra_rub');
  set maxIskraRub(double? value) => setField<double>('max_iskra_rub', value);

  double? get totalSumMinusIskraByn =>
      getField<double>('total_sum_minus_iskra_byn');
  set totalSumMinusIskraByn(double? value) =>
      setField<double>('total_sum_minus_iskra_byn', value);

  double? get totalSumMinusIskraRub =>
      getField<double>('total_sum_minus_iskra_rub');
  set totalSumMinusIskraRub(double? value) =>
      setField<double>('total_sum_minus_iskra_rub', value);

  double? get discountPlusIskraByn =>
      getField<double>('discount_plus_iskra_byn');
  set discountPlusIskraByn(double? value) =>
      setField<double>('discount_plus_iskra_byn', value);

  double? get discountPlusIskraRub =>
      getField<double>('discount_plus_iskra_rub');
  set discountPlusIskraRub(double? value) =>
      setField<double>('discount_plus_iskra_rub', value);

  double? get nonPairedSumRub => getField<double>('non_paired_sum_rub');
  set nonPairedSumRub(double? value) =>
      setField<double>('non_paired_sum_rub', value);

  double? get nonPairedSumByn => getField<double>('non_paired_sum_byn');
  set nonPairedSumByn(double? value) =>
      setField<double>('non_paired_sum_byn', value);

  double? get nonPairedSumMinusIskraRub =>
      getField<double>('non_paired_sum_minus_iskra_rub');
  set nonPairedSumMinusIskraRub(double? value) =>
      setField<double>('non_paired_sum_minus_iskra_rub', value);

  double? get nonPairedSumMinusIskraByn =>
      getField<double>('non_paired_sum_minus_iskra_byn');
  set nonPairedSumMinusIskraByn(double? value) =>
      setField<double>('non_paired_sum_minus_iskra_byn', value);
}

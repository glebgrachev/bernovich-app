import '../database.dart';

class ConstantsTable extends SupabaseTable<ConstantsRow> {
  @override
  String get tableName => 'constants';

  @override
  ConstantsRow createRow(Map<String, dynamic> data) => ConstantsRow(data);
}

class ConstantsRow extends SupabaseDataRow {
  ConstantsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ConstantsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  int get limitSumOrder => getField<int>('limit_sum_order')!;
  set limitSumOrder(int value) => setField<int>('limit_sum_order', value);

  int get limitFreeDelivery => getField<int>('limit_free_delivery')!;
  set limitFreeDelivery(int value) =>
      setField<int>('limit_free_delivery', value);

  int get fixDeliveryForClient => getField<int>('fix_delivery_for_client')!;
  set fixDeliveryForClient(int value) =>
      setField<int>('fix_delivery_for_client', value);

  int get iskraRate => getField<int>('iskra_rate')!;
  set iskraRate(int value) => setField<int>('iskra_rate', value);

  int get courierRbLimit => getField<int>('courier_rb_limit')!;
  set courierRbLimit(int value) => setField<int>('courier_rb_limit', value);

  int? get europostRbLimit => getField<int>('europost_rb_limit');
  set europostRbLimit(int? value) => setField<int>('europost_rb_limit', value);

  int? get postRbLimit => getField<int>('post_rb_limit');
  set postRbLimit(int? value) => setField<int>('post_rb_limit', value);

  int? get sdekRbLimit => getField<int>('sdek_rb_limit');
  set sdekRbLimit(int? value) => setField<int>('sdek_rb_limit', value);

  double get bynRubRate => getField<double>('byn_rub_rate')!;
  set bynRubRate(double value) => setField<double>('byn_rub_rate', value);

  int get maxIskraUsageRate => getField<int>('max_iskra_usage_rate')!;
  set maxIskraUsageRate(int value) =>
      setField<int>('max_iskra_usage_rate', value);

  int? get iskraToByn => getField<int>('iskra_to_byn');
  set iskraToByn(int? value) => setField<int>('iskra_to_byn', value);

  int? get iskraToRub => getField<int>('iskra_to_rub');
  set iskraToRub(int? value) => setField<int>('iskra_to_rub', value);

  int get proPriceBel => getField<int>('pro_price_bel')!;
  set proPriceBel(int value) => setField<int>('pro_price_bel', value);

  int get iskraForProCode => getField<int>('iskra_for_pro_code')!;
  set iskraForProCode(int value) => setField<int>('iskra_for_pro_code', value);

  int? get blogerDiscount => getField<int>('bloger_discount');
  set blogerDiscount(int? value) => setField<int>('bloger_discount', value);

  String get successText => getField<String>('success_text')!;
  set successText(String value) => setField<String>('success_text', value);

  double? get proDiscount => getField<double>('pro_discount');
  set proDiscount(double? value) => setField<double>('pro_discount', value);

  double get giftPriceByn => getField<double>('gift_price_byn')!;
  set giftPriceByn(double value) => setField<double>('gift_price_byn', value);

  double get giftPriceRub => getField<double>('gift_price_rub')!;
  set giftPriceRub(double value) => setField<double>('gift_price_rub', value);

  int get welcomeRate => getField<int>('welcome_rate')!;
  set welcomeRate(int value) => setField<int>('welcome_rate', value);
}

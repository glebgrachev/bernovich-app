import '../database.dart';

class DeliveryRulesTable extends SupabaseTable<DeliveryRulesRow> {
  @override
  String get tableName => 'delivery_rules';

  @override
  DeliveryRulesRow createRow(Map<String, dynamic> data) =>
      DeliveryRulesRow(data);
}

class DeliveryRulesRow extends SupabaseDataRow {
  DeliveryRulesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => DeliveryRulesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int? get countryId => getField<int>('country_id');
  set countryId(int? value) => setField<int>('country_id', value);

  String get country => getField<String>('country')!;
  set country(String value) => setField<String>('country', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  String get deliveryType => getField<String>('delivery_type')!;
  set deliveryType(String value) => setField<String>('delivery_type', value);

  double get basePriceRegular => getField<double>('base_price_regular')!;
  set basePriceRegular(double value) =>
      setField<double>('base_price_regular', value);

  double? get freeShippingRegular => getField<double>('free_shipping_regular');
  set freeShippingRegular(double? value) =>
      setField<double>('free_shipping_regular', value);

  double? get basePricePro => getField<double>('base_price_pro');
  set basePricePro(double? value) => setField<double>('base_price_pro', value);

  double? get freeShippingPro => getField<double>('free_shipping_pro');
  set freeShippingPro(double? value) =>
      setField<double>('free_shipping_pro', value);

  String get currencyCode => getField<String>('currency_code')!;
  set currencyCode(String value) => setField<String>('currency_code', value);

  bool get isActive => getField<bool>('is_active')!;
  set isActive(bool value) => setField<bool>('is_active', value);

  bool get isDefault => getField<bool>('is_default')!;
  set isDefault(bool value) => setField<bool>('is_default', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  DateTime get updatedAt => getField<DateTime>('updated_at')!;
  set updatedAt(DateTime value) => setField<DateTime>('updated_at', value);

  bool? get forMinsk => getField<bool>('for_minsk');
  set forMinsk(bool? value) => setField<bool>('for_minsk', value);

  String? get countryIso => getField<String>('country_iso');
  set countryIso(String? value) => setField<String>('country_iso', value);
}

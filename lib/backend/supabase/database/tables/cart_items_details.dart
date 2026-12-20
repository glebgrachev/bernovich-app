import '../database.dart';

class CartItemsDetailsTable extends SupabaseTable<CartItemsDetailsRow> {
  @override
  String get tableName => 'cart_items_details';

  @override
  CartItemsDetailsRow createRow(Map<String, dynamic> data) =>
      CartItemsDetailsRow(data);
}

class CartItemsDetailsRow extends SupabaseDataRow {
  CartItemsDetailsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CartItemsDetailsTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get count => getField<int>('count');
  set count(int? value) => setField<int>('count', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  double? get sumPosition => getField<double>('sum_position');
  set sumPosition(double? value) => setField<double>('sum_position', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  double? get weight => getField<double>('weight');
  set weight(double? value) => setField<double>('weight', value);

  int? get productId => getField<int>('product_id');
  set productId(int? value) => setField<int>('product_id', value);

  double? get priceCur => getField<double>('price_cur');
  set priceCur(double? value) => setField<double>('price_cur', value);

  double? get sumPositionCur => getField<double>('sum_position_cur');
  set sumPositionCur(double? value) =>
      setField<double>('sum_position_cur', value);

  String? get currencyCode => getField<String>('currency_code');
  set currencyCode(String? value) => setField<String>('currency_code', value);

  String? get color => getField<String>('color');
  set color(String? value) => setField<String>('color', value);

  String? get cover => getField<String>('cover');
  set cover(String? value) => setField<String>('cover', value);

  double? get priceFull => getField<double>('price_full');
  set priceFull(double? value) => setField<double>('price_full', value);

  double? get priceFullCur => getField<double>('price_full_cur');
  set priceFullCur(double? value) => setField<double>('price_full_cur', value);

  double? get sumPositionFull => getField<double>('sum_position_full');
  set sumPositionFull(double? value) =>
      setField<double>('sum_position_full', value);

  double? get sumPosFullCur => getField<double>('sum_pos_full_cur');
  set sumPosFullCur(double? value) =>
      setField<double>('sum_pos_full_cur', value);

  double? get pricePair => getField<double>('price_pair');
  set pricePair(double? value) => setField<double>('price_pair', value);

  double? get pricePairCur => getField<double>('price_pair_cur');
  set pricePairCur(double? value) => setField<double>('price_pair_cur', value);

  double? get proPrice => getField<double>('pro_price');
  set proPrice(double? value) => setField<double>('pro_price', value);

  double? get proSum => getField<double>('pro_sum');
  set proSum(double? value) => setField<double>('pro_sum', value);

  double? get proPriceCur => getField<double>('pro_price_cur');
  set proPriceCur(double? value) => setField<double>('pro_price_cur', value);

  double? get proSumCur => getField<double>('pro_sum_cur');
  set proSumCur(double? value) => setField<double>('pro_sum_cur', value);

  String? get productPhoto => getField<String>('product_photo');
  set productPhoto(String? value) => setField<String>('product_photo', value);

  String? get productUnit => getField<String>('product_unit');
  set productUnit(String? value) => setField<String>('product_unit', value);

  int? get countInStock => getField<int>('count_in_stock');
  set countInStock(int? value) => setField<int>('count_in_stock', value);

  String? get appId => getField<String>('app_id');
  set appId(String? value) => setField<String>('app_id', value);

  String? get oneCId => getField<String>('one_c_id');
  set oneCId(String? value) => setField<String>('one_c_id', value);

  bool? get isPromotional => getField<bool>('is_promotional');
  set isPromotional(bool? value) => setField<bool>('is_promotional', value);

  bool? get isGift => getField<bool>('is_gift');
  set isGift(bool? value) => setField<bool>('is_gift', value);

  bool? get addedAsGift => getField<bool>('added_as_gift');
  set addedAsGift(bool? value) => setField<bool>('added_as_gift', value);
}

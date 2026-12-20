import '../database.dart';

class OrderItemInfoTable extends SupabaseTable<OrderItemInfoRow> {
  @override
  String get tableName => 'order_item_info';

  @override
  OrderItemInfoRow createRow(Map<String, dynamic> data) =>
      OrderItemInfoRow(data);
}

class OrderItemInfoRow extends SupabaseDataRow {
  OrderItemInfoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrderItemInfoTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  int? get productId => getField<int>('product_id');
  set productId(int? value) => setField<int>('product_id', value);

  double? get price => getField<double>('price');
  set price(double? value) => setField<double>('price', value);

  int? get count => getField<int>('count');
  set count(int? value) => setField<int>('count', value);

  double? get sum => getField<double>('sum');
  set sum(double? value) => setField<double>('sum', value);

  int? get orderId => getField<int>('order_id');
  set orderId(int? value) => setField<int>('order_id', value);

  double? get priceCur => getField<double>('price_cur');
  set priceCur(double? value) => setField<double>('price_cur', value);

  double? get sumCur => getField<double>('sum_cur');
  set sumCur(double? value) => setField<double>('sum_cur', value);

  String? get currencyCode => getField<String>('currency_code');
  set currencyCode(String? value) => setField<String>('currency_code', value);

  double? get pricePro => getField<double>('price_pro');
  set pricePro(double? value) => setField<double>('price_pro', value);

  double? get priceProCur => getField<double>('price_pro_cur');
  set priceProCur(double? value) => setField<double>('price_pro_cur', value);

  double? get sumPro => getField<double>('sum_pro');
  set sumPro(double? value) => setField<double>('sum_pro', value);

  double? get sumProCur => getField<double>('sum_pro_cur');
  set sumProCur(double? value) => setField<double>('sum_pro_cur', value);

  String? get productName => getField<String>('product_name');
  set productName(String? value) => setField<String>('product_name', value);

  String? get productUnit => getField<String>('product_unit');
  set productUnit(String? value) => setField<String>('product_unit', value);

  String? get productPhoto => getField<String>('product_photo');
  set productPhoto(String? value) => setField<String>('product_photo', value);

  String? get color => getField<String>('color');
  set color(String? value) => setField<String>('color', value);

  bool? get proUser => getField<bool>('pro_user');
  set proUser(bool? value) => setField<bool>('pro_user', value);
}

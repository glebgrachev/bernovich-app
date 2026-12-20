import '../database.dart';

class ItemsTable extends SupabaseTable<ItemsRow> {
  @override
  String get tableName => 'items';

  @override
  ItemsRow createRow(Map<String, dynamic> data) => ItemsRow(data);
}

class ItemsRow extends SupabaseDataRow {
  ItemsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ItemsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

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

  double get priceCur => getField<double>('price_cur')!;
  set priceCur(double value) => setField<double>('price_cur', value);

  double get sumCur => getField<double>('sum_cur')!;
  set sumCur(double value) => setField<double>('sum_cur', value);

  String get currencyCode => getField<String>('currency_code')!;
  set currencyCode(String value) => setField<String>('currency_code', value);

  double? get pricePro => getField<double>('price_pro');
  set pricePro(double? value) => setField<double>('price_pro', value);

  double? get priceProCur => getField<double>('price_pro_cur');
  set priceProCur(double? value) => setField<double>('price_pro_cur', value);

  double? get sumPro => getField<double>('sum_pro');
  set sumPro(double? value) => setField<double>('sum_pro', value);

  double? get sumProCur => getField<double>('sum_pro_cur');
  set sumProCur(double? value) => setField<double>('sum_pro_cur', value);
}

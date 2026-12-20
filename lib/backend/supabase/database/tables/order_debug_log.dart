import '../database.dart';

class OrderDebugLogTable extends SupabaseTable<OrderDebugLogRow> {
  @override
  String get tableName => 'order_debug_log';

  @override
  OrderDebugLogRow createRow(Map<String, dynamic> data) =>
      OrderDebugLogRow(data);
}

class OrderDebugLogRow extends SupabaseDataRow {
  OrderDebugLogRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrderDebugLogTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int? get orderId => getField<int>('order_id');
  set orderId(int? value) => setField<int>('order_id', value);

  int? get cartId => getField<int>('cart_id');
  set cartId(int? value) => setField<int>('cart_id', value);

  int? get productId => getField<int>('product_id');
  set productId(int? value) => setField<int>('product_id', value);

  double? get cartPrice => getField<double>('cart_price');
  set cartPrice(double? value) => setField<double>('cart_price', value);

  double? get itemPrice => getField<double>('item_price');
  set itemPrice(double? value) => setField<double>('item_price', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}

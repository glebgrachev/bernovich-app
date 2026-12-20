import '../database.dart';

class OrdersDeletedTable extends SupabaseTable<OrdersDeletedRow> {
  @override
  String get tableName => 'orders_deleted';

  @override
  OrdersDeletedRow createRow(Map<String, dynamic> data) =>
      OrdersDeletedRow(data);
}

class OrdersDeletedRow extends SupabaseDataRow {
  OrdersDeletedRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrdersDeletedTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  bool? get statusPayment => getField<bool>('status_payment');
  set statusPayment(bool? value) => setField<bool>('status_payment', value);

  int? get sumOrder => getField<int>('sum_order');
  set sumOrder(int? value) => setField<int>('sum_order', value);

  DateTime get deletedAt => getField<DateTime>('deleted_at')!;
  set deletedAt(DateTime value) => setField<DateTime>('deleted_at', value);
}

import '../database.dart';

class AdminsOrdersByDayTable extends SupabaseTable<AdminsOrdersByDayRow> {
  @override
  String get tableName => 'admins_orders_by_day';

  @override
  AdminsOrdersByDayRow createRow(Map<String, dynamic> data) =>
      AdminsOrdersByDayRow(data);
}

class AdminsOrdersByDayRow extends SupabaseDataRow {
  AdminsOrdersByDayRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AdminsOrdersByDayTable();

  DateTime? get dateDone => getField<DateTime>('date_done');
  set dateDone(DateTime? value) => setField<DateTime>('date_done', value);

  double? get sumOrders => getField<double>('sum_orders');
  set sumOrders(double? value) => setField<double>('sum_orders', value);

  int? get ordersCount => getField<int>('orders_count');
  set ordersCount(int? value) => setField<int>('orders_count', value);
}

import '../database.dart';

class AdminAnalyticsTable extends SupabaseTable<AdminAnalyticsRow> {
  @override
  String get tableName => 'admin_analytics';

  @override
  AdminAnalyticsRow createRow(Map<String, dynamic> data) =>
      AdminAnalyticsRow(data);
}

class AdminAnalyticsRow extends SupabaseDataRow {
  AdminAnalyticsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AdminAnalyticsTable();

  double? get sumOrdersMonth => getField<double>('sum_orders_month');
  set sumOrdersMonth(double? value) =>
      setField<double>('sum_orders_month', value);

  double? get sumOrdersLastMonth => getField<double>('sum_orders_last_month');
  set sumOrdersLastMonth(double? value) =>
      setField<double>('sum_orders_last_month', value);

  double? get sumOrdersYear => getField<double>('sum_orders_year');
  set sumOrdersYear(double? value) =>
      setField<double>('sum_orders_year', value);

  double? get sumDelta => getField<double>('sum_delta');
  set sumDelta(double? value) => setField<double>('sum_delta', value);

  int? get ordersMonth => getField<int>('orders_month');
  set ordersMonth(int? value) => setField<int>('orders_month', value);

  int? get ordersLastMonth => getField<int>('orders_last_month');
  set ordersLastMonth(int? value) => setField<int>('orders_last_month', value);

  int? get ordersYear => getField<int>('orders_year');
  set ordersYear(int? value) => setField<int>('orders_year', value);

  int? get ordersDelta => getField<int>('orders_delta');
  set ordersDelta(int? value) => setField<int>('orders_delta', value);

  int? get ordersTotal => getField<int>('orders_total');
  set ordersTotal(int? value) => setField<int>('orders_total', value);

  double? get ratioMonth => getField<double>('ratio_month');
  set ratioMonth(double? value) => setField<double>('ratio_month', value);

  double? get ratioYear => getField<double>('ratio_year');
  set ratioYear(double? value) => setField<double>('ratio_year', value);

  int? get newClientsMonth => getField<int>('new_clients_month');
  set newClientsMonth(int? value) => setField<int>('new_clients_month', value);

  int? get newClientsLastMonth => getField<int>('new_clients_last_month');
  set newClientsLastMonth(int? value) =>
      setField<int>('new_clients_last_month', value);

  int? get newClientsDelta => getField<int>('new_clients_delta');
  set newClientsDelta(int? value) => setField<int>('new_clients_delta', value);
}

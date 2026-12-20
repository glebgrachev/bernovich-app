import '../database.dart';

class AnalyticsCitiesTable extends SupabaseTable<AnalyticsCitiesRow> {
  @override
  String get tableName => 'analytics_cities';

  @override
  AnalyticsCitiesRow createRow(Map<String, dynamic> data) =>
      AnalyticsCitiesRow(data);
}

class AnalyticsCitiesRow extends SupabaseDataRow {
  AnalyticsCitiesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AnalyticsCitiesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get periodMonth => getField<DateTime>('period_month')!;
  set periodMonth(DateTime value) => setField<DateTime>('period_month', value);

  String get city => getField<String>('city')!;
  set city(String value) => setField<String>('city', value);

  int get ordersTotal => getField<int>('orders_total')!;
  set ordersTotal(int value) => setField<int>('orders_total', value);

  double get revenueTotalByn => getField<double>('revenue_total_byn')!;
  set revenueTotalByn(double value) =>
      setField<double>('revenue_total_byn', value);

  int get deltaOrders => getField<int>('delta_orders')!;
  set deltaOrders(int value) => setField<int>('delta_orders', value);

  int get deltaRevenue => getField<int>('delta_revenue')!;
  set deltaRevenue(int value) => setField<int>('delta_revenue', value);
}

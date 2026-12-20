import '../database.dart';

class AnalyticsCurrentCitiesTable
    extends SupabaseTable<AnalyticsCurrentCitiesRow> {
  @override
  String get tableName => 'analytics_current_cities';

  @override
  AnalyticsCurrentCitiesRow createRow(Map<String, dynamic> data) =>
      AnalyticsCurrentCitiesRow(data);
}

class AnalyticsCurrentCitiesRow extends SupabaseDataRow {
  AnalyticsCurrentCitiesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AnalyticsCurrentCitiesTable();

  DateTime? get periodMonth => getField<DateTime>('period_month');
  set periodMonth(DateTime? value) => setField<DateTime>('period_month', value);

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  int? get ordersTotal => getField<int>('orders_total');
  set ordersTotal(int? value) => setField<int>('orders_total', value);

  double? get revenueTotalByn => getField<double>('revenue_total_byn');
  set revenueTotalByn(double? value) =>
      setField<double>('revenue_total_byn', value);

  int? get deltaOrders => getField<int>('delta_orders');
  set deltaOrders(int? value) => setField<int>('delta_orders', value);

  int? get deltaRevenue => getField<int>('delta_revenue');
  set deltaRevenue(int? value) => setField<int>('delta_revenue', value);
}

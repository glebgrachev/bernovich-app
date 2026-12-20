import '../database.dart';

class AnalyticsCurrentPromocodesTable
    extends SupabaseTable<AnalyticsCurrentPromocodesRow> {
  @override
  String get tableName => 'analytics_current_promocodes';

  @override
  AnalyticsCurrentPromocodesRow createRow(Map<String, dynamic> data) =>
      AnalyticsCurrentPromocodesRow(data);
}

class AnalyticsCurrentPromocodesRow extends SupabaseDataRow {
  AnalyticsCurrentPromocodesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AnalyticsCurrentPromocodesTable();

  DateTime? get periodMonth => getField<DateTime>('period_month');
  set periodMonth(DateTime? value) => setField<DateTime>('period_month', value);

  String? get bloggerId => getField<String>('blogger_id');
  set bloggerId(String? value) => setField<String>('blogger_id', value);

  String? get bloggerName => getField<String>('blogger_name');
  set bloggerName(String? value) => setField<String>('blogger_name', value);

  int? get ordersTotal => getField<int>('orders_total');
  set ordersTotal(int? value) => setField<int>('orders_total', value);

  double? get revenueTotal => getField<double>('revenue_total');
  set revenueTotal(double? value) => setField<double>('revenue_total', value);

  double? get revenueTotalByn => getField<double>('revenue_total_byn');
  set revenueTotalByn(double? value) =>
      setField<double>('revenue_total_byn', value);

  double? get revenueTotalCurRub => getField<double>('revenue_total_cur_rub');
  set revenueTotalCurRub(double? value) =>
      setField<double>('revenue_total_cur_rub', value);

  double? get revenueTotalCurByn => getField<double>('revenue_total_cur_byn');
  set revenueTotalCurByn(double? value) =>
      setField<double>('revenue_total_cur_byn', value);

  double? get deltaOrders => getField<double>('delta_orders');
  set deltaOrders(double? value) => setField<double>('delta_orders', value);

  double? get deltaRevenue => getField<double>('delta_revenue');
  set deltaRevenue(double? value) => setField<double>('delta_revenue', value);

  int? get totalOrdersCurrentMonth =>
      getField<int>('total_orders_current_month');
  set totalOrdersCurrentMonth(int? value) =>
      setField<int>('total_orders_current_month', value);

  double? get totalRevenueCurrentMonth =>
      getField<double>('total_revenue_current_month');
  set totalRevenueCurrentMonth(double? value) =>
      setField<double>('total_revenue_current_month', value);
}

import '../database.dart';

class AnalyticsPromocodesTable extends SupabaseTable<AnalyticsPromocodesRow> {
  @override
  String get tableName => 'analytics_promocodes';

  @override
  AnalyticsPromocodesRow createRow(Map<String, dynamic> data) =>
      AnalyticsPromocodesRow(data);
}

class AnalyticsPromocodesRow extends SupabaseDataRow {
  AnalyticsPromocodesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AnalyticsPromocodesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get periodMonth => getField<DateTime>('period_month')!;
  set periodMonth(DateTime value) => setField<DateTime>('period_month', value);

  String get bloggerId => getField<String>('blogger_id')!;
  set bloggerId(String value) => setField<String>('blogger_id', value);

  String? get bloggerName => getField<String>('blogger_name');
  set bloggerName(String? value) => setField<String>('blogger_name', value);

  int get ordersTotal => getField<int>('orders_total')!;
  set ordersTotal(int value) => setField<int>('orders_total', value);

  double get revenueTotal => getField<double>('revenue_total')!;
  set revenueTotal(double value) => setField<double>('revenue_total', value);

  int get deltaOrders => getField<int>('delta_orders')!;
  set deltaOrders(int value) => setField<int>('delta_orders', value);

  int get deltaRevenue => getField<int>('delta_revenue')!;
  set deltaRevenue(int value) => setField<int>('delta_revenue', value);

  double get revenueTotalByn => getField<double>('revenue_total_byn')!;
  set revenueTotalByn(double value) =>
      setField<double>('revenue_total_byn', value);

  double get revenueTotalCurRub => getField<double>('revenue_total_cur_rub')!;
  set revenueTotalCurRub(double value) =>
      setField<double>('revenue_total_cur_rub', value);

  double get revenueTotalCurByn => getField<double>('revenue_total_cur_byn')!;
  set revenueTotalCurByn(double value) =>
      setField<double>('revenue_total_cur_byn', value);
}

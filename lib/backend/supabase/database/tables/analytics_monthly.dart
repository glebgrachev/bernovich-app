import '../database.dart';

class AnalyticsMonthlyTable extends SupabaseTable<AnalyticsMonthlyRow> {
  @override
  String get tableName => 'analytics_monthly';

  @override
  AnalyticsMonthlyRow createRow(Map<String, dynamic> data) =>
      AnalyticsMonthlyRow(data);
}

class AnalyticsMonthlyRow extends SupabaseDataRow {
  AnalyticsMonthlyRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AnalyticsMonthlyTable();

  DateTime get periodMonth => getField<DateTime>('period_month')!;
  set periodMonth(DateTime value) => setField<DateTime>('period_month', value);

  double get revenueTotalByn => getField<double>('revenue_total_byn')!;
  set revenueTotalByn(double value) =>
      setField<double>('revenue_total_byn', value);

  double get revenueTotalCurRub => getField<double>('revenue_total_cur_rub')!;
  set revenueTotalCurRub(double value) =>
      setField<double>('revenue_total_cur_rub', value);

  double? get revenueTotalCurByn => getField<double>('revenue_total_cur_byn');
  set revenueTotalCurByn(double? value) =>
      setField<double>('revenue_total_cur_byn', value);

  int get ordersTotal => getField<int>('orders_total')!;
  set ordersTotal(int value) => setField<int>('orders_total', value);

  int get ordersTotalByn => getField<int>('orders_total_byn')!;
  set ordersTotalByn(int value) => setField<int>('orders_total_byn', value);

  int get ordersTotalRub => getField<int>('orders_total_rub')!;
  set ordersTotalRub(int value) => setField<int>('orders_total_rub', value);

  double? get deltaRevenue => getField<double>('delta_revenue');
  set deltaRevenue(double? value) => setField<double>('delta_revenue', value);

  double? get deltaOrders => getField<double>('delta_orders');
  set deltaOrders(double? value) => setField<double>('delta_orders', value);

  double get revenueRegularByn => getField<double>('revenue_regular_byn')!;
  set revenueRegularByn(double value) =>
      setField<double>('revenue_regular_byn', value);

  double get revenueRegularCurRub =>
      getField<double>('revenue_regular_cur_rub')!;
  set revenueRegularCurRub(double value) =>
      setField<double>('revenue_regular_cur_rub', value);

  double? get revenueRegularCurByn =>
      getField<double>('revenue_regular_cur_byn');
  set revenueRegularCurByn(double? value) =>
      setField<double>('revenue_regular_cur_byn', value);

  int get ordersRegular => getField<int>('orders_regular')!;
  set ordersRegular(int value) => setField<int>('orders_regular', value);

  int get ordersRegularByn => getField<int>('orders_regular_byn')!;
  set ordersRegularByn(int value) => setField<int>('orders_regular_byn', value);

  int get ordersRegularRub => getField<int>('orders_regular_rub')!;
  set ordersRegularRub(int value) => setField<int>('orders_regular_rub', value);

  double? get deltaRevenueRegular => getField<double>('delta_revenue_regular');
  set deltaRevenueRegular(double? value) =>
      setField<double>('delta_revenue_regular', value);

  double? get deltaOrdersRegular => getField<double>('delta_orders_regular');
  set deltaOrdersRegular(double? value) =>
      setField<double>('delta_orders_regular', value);

  double get revenueProByn => getField<double>('revenue_pro_byn')!;
  set revenueProByn(double value) => setField<double>('revenue_pro_byn', value);

  double get revenueProCurRub => getField<double>('revenue_pro_cur_rub')!;
  set revenueProCurRub(double value) =>
      setField<double>('revenue_pro_cur_rub', value);

  double? get revenueProCurByn => getField<double>('revenue_pro_cur_byn');
  set revenueProCurByn(double? value) =>
      setField<double>('revenue_pro_cur_byn', value);

  int get ordersPro => getField<int>('orders_pro')!;
  set ordersPro(int value) => setField<int>('orders_pro', value);

  int get ordersProByn => getField<int>('orders_pro_byn')!;
  set ordersProByn(int value) => setField<int>('orders_pro_byn', value);

  int get ordersProRub => getField<int>('orders_pro_rub')!;
  set ordersProRub(int value) => setField<int>('orders_pro_rub', value);

  double? get deltaRevenuePro => getField<double>('delta_revenue_pro');
  set deltaRevenuePro(double? value) =>
      setField<double>('delta_revenue_pro', value);

  double? get deltaOrdersPro => getField<double>('delta_orders_pro');
  set deltaOrdersPro(double? value) =>
      setField<double>('delta_orders_pro', value);
}

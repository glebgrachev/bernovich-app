import '../database.dart';

class OrdersWithAllDataTable extends SupabaseTable<OrdersWithAllDataRow> {
  @override
  String get tableName => 'orders_with_all_data';

  @override
  OrdersWithAllDataRow createRow(Map<String, dynamic> data) =>
      OrdersWithAllDataRow(data);
}

class OrdersWithAllDataRow extends SupabaseDataRow {
  OrdersWithAllDataRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrdersWithAllDataTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get clientAddress => getField<String>('client_address');
  set clientAddress(String? value) => setField<String>('client_address', value);

  DateTime? get dateDone => getField<DateTime>('date_done');
  set dateDone(DateTime? value) => setField<DateTime>('date_done', value);

  bool? get reviewed => getField<bool>('reviewed');
  set reviewed(bool? value) => setField<bool>('reviewed', value);

  double? get sumOrder => getField<double>('sum_order');
  set sumOrder(double? value) => setField<double>('sum_order', value);

  double? get sumDelivery => getField<double>('sum_delivery');
  set sumDelivery(double? value) => setField<double>('sum_delivery', value);

  double? get sumToPay => getField<double>('sum_to_pay');
  set sumToPay(double? value) => setField<double>('sum_to_pay', value);

  bool? get statusPayment => getField<bool>('status_payment');
  set statusPayment(bool? value) => setField<bool>('status_payment', value);

  String? get paymentId => getField<String>('payment_id');
  set paymentId(String? value) => setField<String>('payment_id', value);

  String? get promoCode => getField<String>('promo_code');
  set promoCode(String? value) => setField<String>('promo_code', value);

  String? get tempOrderId => getField<String>('temp_order_id');
  set tempOrderId(String? value) => setField<String>('temp_order_id', value);

  double? get promoDiscount => getField<double>('promo_discount');
  set promoDiscount(double? value) => setField<double>('promo_discount', value);

  int? get paymentAttempts => getField<int>('payment_attempts');
  set paymentAttempts(int? value) => setField<int>('payment_attempts', value);

  int? get promoId => getField<int>('promo_id');
  set promoId(int? value) => setField<int>('promo_id', value);

  String? get deliveryStatus => getField<String>('delivery_status');
  set deliveryStatus(String? value) =>
      setField<String>('delivery_status', value);

  double? get sumDiscountPromo => getField<double>('sum_discount_promo');
  set sumDiscountPromo(double? value) =>
      setField<double>('sum_discount_promo', value);

  String? get comment => getField<String>('comment');
  set comment(String? value) => setField<String>('comment', value);

  String? get statusPaymentUkassa => getField<String>('status_payment_Ukassa');
  set statusPaymentUkassa(String? value) =>
      setField<String>('status_payment_Ukassa', value);

  bool? get proUser => getField<bool>('pro_user');
  set proUser(bool? value) => setField<bool>('pro_user', value);

  double? get sumOrderCurrency => getField<double>('sum_order_currency');
  set sumOrderCurrency(double? value) =>
      setField<double>('sum_order_currency', value);

  double? get sumDeliveryCurrency => getField<double>('sum_delivery_currency');
  set sumDeliveryCurrency(double? value) =>
      setField<double>('sum_delivery_currency', value);

  double? get sumToPayCurrency => getField<double>('sum_to_pay_currency');
  set sumToPayCurrency(double? value) =>
      setField<double>('sum_to_pay_currency', value);

  String? get currencyCode => getField<String>('currency_code');
  set currencyCode(String? value) => setField<String>('currency_code', value);

  double? get currencyRate => getField<double>('currency_rate');
  set currencyRate(double? value) => setField<double>('currency_rate', value);

  String? get bloggerId => getField<String>('blogger_id');
  set bloggerId(String? value) => setField<String>('blogger_id', value);

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  String? get customerName => getField<String>('customer_name');
  set customerName(String? value) => setField<String>('customer_name', value);

  String? get customerSurname => getField<String>('customer_surname');
  set customerSurname(String? value) =>
      setField<String>('customer_surname', value);

  String? get customerAvatar => getField<String>('customer_avatar');
  set customerAvatar(String? value) =>
      setField<String>('customer_avatar', value);

  String? get customerPhone => getField<String>('customer_phone');
  set customerPhone(String? value) => setField<String>('customer_phone', value);

  String? get bloggerName => getField<String>('blogger_name');
  set bloggerName(String? value) => setField<String>('blogger_name', value);

  String? get bloggerSurname => getField<String>('blogger_surname');
  set bloggerSurname(String? value) =>
      setField<String>('blogger_surname', value);

  String? get bloggerAvatar => getField<String>('blogger_avatar');
  set bloggerAvatar(String? value) => setField<String>('blogger_avatar', value);

  int? get totalOrders => getField<int>('total_orders');
  set totalOrders(int? value) => setField<int>('total_orders', value);
}

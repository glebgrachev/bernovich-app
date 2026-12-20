import '../database.dart';

class OrdersTable extends SupabaseTable<OrdersRow> {
  @override
  String get tableName => 'orders';

  @override
  OrdersRow createRow(Map<String, dynamic> data) => OrdersRow(data);
}

class OrdersRow extends SupabaseDataRow {
  OrdersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OrdersTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String get status => getField<String>('status')!;
  set status(String value) => setField<String>('status', value);

  String? get clientAddress => getField<String>('client_address');
  set clientAddress(String? value) => setField<String>('client_address', value);

  DateTime? get dateDone => getField<DateTime>('date_done');
  set dateDone(DateTime? value) => setField<DateTime>('date_done', value);

  bool get reviewed => getField<bool>('reviewed')!;
  set reviewed(bool value) => setField<bool>('reviewed', value);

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

  String get currencyCode => getField<String>('currency_code')!;
  set currencyCode(String value) => setField<String>('currency_code', value);

  double? get currencyRate => getField<double>('currency_rate');
  set currencyRate(double? value) => setField<double>('currency_rate', value);

  String? get bloggerId => getField<String>('blogger_id');
  set bloggerId(String? value) => setField<String>('blogger_id', value);

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  int? get recipientId => getField<int>('recipient_id');
  set recipientId(int? value) => setField<int>('recipient_id', value);

  String? get europostWarehouse => getField<String>('europost_warehouse');
  set europostWarehouse(String? value) =>
      setField<String>('europost_warehouse', value);

  String? get europostName => getField<String>('europost_name');
  set europostName(String? value) => setField<String>('europost_name', value);

  String? get sdekPoint => getField<String>('sdek_point');
  set sdekPoint(String? value) => setField<String>('sdek_point', value);

  String? get sdekAddress => getField<String>('sdek_address');
  set sdekAddress(String? value) => setField<String>('sdek_address', value);

  String? get deliveryType => getField<String>('delivery_type');
  set deliveryType(String? value) => setField<String>('delivery_type', value);

  double? get sumDiscPromoCur => getField<double>('sum_disc_promo_cur');
  set sumDiscPromoCur(double? value) =>
      setField<double>('sum_disc_promo_cur', value);

  int? get bonusesEarned => getField<int>('bonuses_earned');
  set bonusesEarned(int? value) => setField<int>('bonuses_earned', value);

  String? get orderType => getField<String>('order_type');
  set orderType(String? value) => setField<String>('order_type', value);

  String? get usedProPromocode => getField<String>('used_pro_promocode');
  set usedProPromocode(String? value) =>
      setField<String>('used_pro_promocode', value);

  int get iskraUsed => getField<int>('iskra_used')!;
  set iskraUsed(int value) => setField<int>('iskra_used', value);

  String? get pdfUrl => getField<String>('pdf_url');
  set pdfUrl(String? value) => setField<String>('pdf_url', value);

  String? get trackId => getField<String>('track_id');
  set trackId(String? value) => setField<String>('track_id', value);

  String? get paymentType => getField<String>('payment_type');
  set paymentType(String? value) => setField<String>('payment_type', value);
}

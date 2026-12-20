import '../database.dart';

class UsersWithOrdersTable extends SupabaseTable<UsersWithOrdersRow> {
  @override
  String get tableName => 'users_with_orders';

  @override
  UsersWithOrdersRow createRow(Map<String, dynamic> data) =>
      UsersWithOrdersRow(data);
}

class UsersWithOrdersRow extends SupabaseDataRow {
  UsersWithOrdersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsersWithOrdersTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get firebaseUid => getField<String>('firebase_uid');
  set firebaseUid(String? value) => setField<String>('firebase_uid', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get role => getField<String>('role');
  set role(String? value) => setField<String>('role', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);

  String? get userRole => getField<String>('user_role');
  set userRole(String? value) => setField<String>('user_role', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get surname => getField<String>('surname');
  set surname(String? value) => setField<String>('surname', value);

  String? get fullName => getField<String>('full_name');
  set fullName(String? value) => setField<String>('full_name', value);

  String? get avatarUrl => getField<String>('avatar_url');
  set avatarUrl(String? value) => setField<String>('avatar_url', value);

  String? get phone => getField<String>('phone');
  set phone(String? value) => setField<String>('phone', value);

  DateTime? get birthday => getField<DateTime>('birthday');
  set birthday(DateTime? value) => setField<DateTime>('birthday', value);

  DateTime? get lastActiveTime => getField<DateTime>('last_active_time');
  set lastActiveTime(DateTime? value) =>
      setField<DateTime>('last_active_time', value);

  int? get sumOrders => getField<int>('sum_orders');
  set sumOrders(int? value) => setField<int>('sum_orders', value);

  bool? get disabled => getField<bool>('disabled');
  set disabled(bool? value) => setField<bool>('disabled', value);

  bool? get pro => getField<bool>('pro');
  set pro(bool? value) => setField<bool>('pro', value);

  DateTime? get proEnds => getField<DateTime>('pro_ends');
  set proEnds(DateTime? value) => setField<DateTime>('pro_ends', value);

  bool? get blogger => getField<bool>('blogger');
  set blogger(bool? value) => setField<bool>('blogger', value);

  bool? get isMinsk => getField<bool>('is_minsk');
  set isMinsk(bool? value) => setField<bool>('is_minsk', value);

  int? get countryId => getField<int>('country_id');
  set countryId(int? value) => setField<int>('country_id', value);

  int? get bonuses => getField<int>('bonuses');
  set bonuses(int? value) => setField<int>('bonuses', value);

  String? get countryIso => getField<String>('country_iso');
  set countryIso(String? value) => setField<String>('country_iso', value);

  String? get nickName => getField<String>('nick_name');
  set nickName(String? value) => setField<String>('nick_name', value);

  String? get bloggerPromocode => getField<String>('blogger_promocode');
  set bloggerPromocode(String? value) =>
      setField<String>('blogger_promocode', value);

  String? get proPromocode => getField<String>('pro_promocode');
  set proPromocode(String? value) => setField<String>('pro_promocode', value);

  String? get youtubeUrl => getField<String>('youtube_url');
  set youtubeUrl(String? value) => setField<String>('youtube_url', value);

  String? get vkUrl => getField<String>('vk_url');
  set vkUrl(String? value) => setField<String>('vk_url', value);

  String? get instagramUrl => getField<String>('instagram_url');
  set instagramUrl(String? value) => setField<String>('instagram_url', value);

  String? get telegramUrl => getField<String>('telegram_url');
  set telegramUrl(String? value) => setField<String>('telegram_url', value);

  String? get otherSite1 => getField<String>('other_site_1');
  set otherSite1(String? value) => setField<String>('other_site_1', value);

  String? get otherSite2 => getField<String>('other_site_2');
  set otherSite2(String? value) => setField<String>('other_site_2', value);

  String? get otherSite3 => getField<String>('other_site_3');
  set otherSite3(String? value) => setField<String>('other_site_3', value);

  int? get bonusesWithdrawn => getField<int>('bonuses_withdrawn');
  set bonusesWithdrawn(int? value) => setField<int>('bonuses_withdrawn', value);

  String? get lastName => getField<String>('last_name');
  set lastName(String? value) => setField<String>('last_name', value);

  bool? get allowNotifications => getField<bool>('allow_notifications');
  set allowNotifications(bool? value) =>
      setField<bool>('allow_notifications', value);

  int? get bonusesEarned => getField<int>('bonuses_earned');
  set bonusesEarned(int? value) => setField<int>('bonuses_earned', value);

  int? get ordersCount => getField<int>('orders_count');
  set ordersCount(int? value) => setField<int>('orders_count', value);

  double? get ordersSum => getField<double>('orders_sum');
  set ordersSum(double? value) => setField<double>('orders_sum', value);

  double? get proSumOrdersCur => getField<double>('pro_sum_orders_cur');
  set proSumOrdersCur(double? value) =>
      setField<double>('pro_sum_orders_cur', value);

  double? get proBaseSumCur => getField<double>('pro_base_sum_cur');
  set proBaseSumCur(double? value) =>
      setField<double>('pro_base_sum_cur', value);

  double? get proDiscountCur => getField<double>('pro_discount_cur');
  set proDiscountCur(double? value) =>
      setField<double>('pro_discount_cur', value);

  int? get ordersUserPromocode => getField<int>('orders_user_promocode');
  set ordersUserPromocode(int? value) =>
      setField<int>('orders_user_promocode', value);

  int? get notificationsCount => getField<int>('notifications_count');
  set notificationsCount(int? value) =>
      setField<int>('notifications_count', value);

  int? get chatCount => getField<int>('chat_count');
  set chatCount(int? value) => setField<int>('chat_count', value);

  int? get cartItems => getField<int>('cart_items');
  set cartItems(int? value) => setField<int>('cart_items', value);

  String? get countryName => getField<String>('country_name');
  set countryName(String? value) => setField<String>('country_name', value);

  int? get proDaysLeft => getField<int>('pro_days_left');
  set proDaysLeft(int? value) => setField<int>('pro_days_left', value);
}

import '../database.dart';

class WaitlistDetailsTable extends SupabaseTable<WaitlistDetailsRow> {
  @override
  String get tableName => 'waitlist_details';

  @override
  WaitlistDetailsRow createRow(Map<String, dynamic> data) =>
      WaitlistDetailsRow(data);
}

class WaitlistDetailsRow extends SupabaseDataRow {
  WaitlistDetailsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WaitlistDetailsTable();

  int? get waitlistId => getField<int>('waitlist_id');
  set waitlistId(int? value) => setField<int>('waitlist_id', value);

  DateTime? get waitlistCreatedAt => getField<DateTime>('waitlist_created_at');
  set waitlistCreatedAt(DateTime? value) =>
      setField<DateTime>('waitlist_created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get userName => getField<String>('user_name');
  set userName(String? value) => setField<String>('user_name', value);

  int? get productId => getField<int>('product_id');
  set productId(int? value) => setField<int>('product_id', value);

  DateTime? get productCreatedAt => getField<DateTime>('product_created_at');
  set productCreatedAt(DateTime? value) =>
      setField<DateTime>('product_created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get shortName => getField<String>('short_name');
  set shortName(String? value) => setField<String>('short_name', value);

  int? get category => getField<int>('category');
  set category(int? value) => setField<int>('category', value);

  int? get subcategory => getField<int>('subcategory');
  set subcategory(int? value) => setField<int>('subcategory', value);

  DateTime? get dateStart => getField<DateTime>('date_start');
  set dateStart(DateTime? value) => setField<DateTime>('date_start', value);

  DateTime? get dateEnd => getField<DateTime>('date_end');
  set dateEnd(DateTime? value) => setField<DateTime>('date_end', value);

  int? get discount => getField<int>('discount');
  set discount(int? value) => setField<int>('discount', value);

  String? get photo => getField<String>('photo');
  set photo(String? value) => setField<String>('photo', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  int? get countInStock => getField<int>('count_in_stock');
  set countInStock(int? value) => setField<int>('count_in_stock', value);

  bool? get highlighted => getField<bool>('highlighted');
  set highlighted(bool? value) => setField<bool>('highlighted', value);

  String? get unit => getField<String>('unit');
  set unit(String? value) => setField<String>('unit', value);

  bool? get isActive => getField<bool>('is_active');
  set isActive(bool? value) => setField<bool>('is_active', value);

  double? get discountPrice => getField<double>('discount_price');
  set discountPrice(double? value) => setField<double>('discount_price', value);

  double? get priceBel => getField<double>('price_bel');
  set priceBel(double? value) => setField<double>('price_bel', value);

  double? get pricePro => getField<double>('price_pro');
  set pricePro(double? value) => setField<double>('price_pro', value);

  double? get priceProRub => getField<double>('price_pro_rub');
  set priceProRub(double? value) => setField<double>('price_pro_rub', value);

  double? get weight => getField<double>('weight');
  set weight(double? value) => setField<double>('weight', value);

  String? get country => getField<String>('country');
  set country(String? value) => setField<String>('country', value);

  List<String> get imagesList => getListField<String>('images_list');
  set imagesList(List<String>? value) =>
      setListField<String>('images_list', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get about => getField<String>('about');
  set about(String? value) => setField<String>('about', value);

  bool? get vegan => getField<bool>('vegan');
  set vegan(bool? value) => setField<bool>('vegan', value);

  int? get diameter => getField<int>('diameter');
  set diameter(int? value) => setField<int>('diameter', value);

  int? get ean => getField<int>('ean');
  set ean(int? value) => setField<int>('ean', value);

  String? get ingredients => getField<String>('ingredients');
  set ingredients(String? value) => setField<String>('ingredients', value);

  double? get carton => getField<double>('carton');
  set carton(double? value) => setField<double>('carton', value);

  double? get glass => getField<double>('glass');
  set glass(double? value) => setField<double>('glass', value);

  double? get aluminium => getField<double>('aluminium');
  set aluminium(double? value) => setField<double>('aluminium', value);

  double? get plastic => getField<double>('plastic');
  set plastic(double? value) => setField<double>('plastic', value);

  String? get color => getField<String>('color');
  set color(String? value) => setField<String>('color', value);

  double? get pricePairBel => getField<double>('price_pair_bel');
  set pricePairBel(double? value) => setField<double>('price_pair_bel', value);

  bool? get newField => getField<bool>('new');
  set newField(bool? value) => setField<bool>('new', value);

  bool? get hit => getField<bool>('hit');
  set hit(bool? value) => setField<bool>('hit', value);

  bool? get liquidation => getField<bool>('liquidation');
  set liquidation(bool? value) => setField<bool>('liquidation', value);

  bool? get sale => getField<bool>('sale');
  set sale(bool? value) => setField<bool>('sale', value);
}

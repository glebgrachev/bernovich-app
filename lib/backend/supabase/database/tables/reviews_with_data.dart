import '../database.dart';

class ReviewsWithDataTable extends SupabaseTable<ReviewsWithDataRow> {
  @override
  String get tableName => 'reviews_with_data';

  @override
  ReviewsWithDataRow createRow(Map<String, dynamic> data) =>
      ReviewsWithDataRow(data);
}

class ReviewsWithDataRow extends SupabaseDataRow {
  ReviewsWithDataRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ReviewsWithDataTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get text => getField<String>('text');
  set text(String? value) => setField<String>('text', value);

  double? get rating => getField<double>('rating');
  set rating(double? value) => setField<double>('rating', value);

  String? get userTriggering => getField<String>('user_triggering');
  set userTriggering(String? value) =>
      setField<String>('user_triggering', value);

  int? get productId => getField<int>('product_id');
  set productId(int? value) => setField<int>('product_id', value);

  String? get sellerResponse => getField<String>('seller_response');
  set sellerResponse(String? value) =>
      setField<String>('seller_response', value);

  List<String> get photos => getListField<String>('photos');
  set photos(List<String>? value) => setListField<String>('photos', value);

  String? get userName => getField<String>('user_name');
  set userName(String? value) => setField<String>('user_name', value);

  String? get userSurname => getField<String>('user_surname');
  set userSurname(String? value) => setField<String>('user_surname', value);
}

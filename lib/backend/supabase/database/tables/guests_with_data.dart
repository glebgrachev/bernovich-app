import '../database.dart';

class GuestsWithDataTable extends SupabaseTable<GuestsWithDataRow> {
  @override
  String get tableName => 'guests_with_data';

  @override
  GuestsWithDataRow createRow(Map<String, dynamic> data) =>
      GuestsWithDataRow(data);
}

class GuestsWithDataRow extends SupabaseDataRow {
  GuestsWithDataRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GuestsWithDataTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get guestUid => getField<String>('guest_uid');
  set guestUid(String? value) => setField<String>('guest_uid', value);

  int? get cartCount => getField<int>('cart_count');
  set cartCount(int? value) => setField<int>('cart_count', value);

  int? get totalItems => getField<int>('total_items');
  set totalItems(int? value) => setField<int>('total_items', value);

  double? get totalAmount => getField<double>('total_amount');
  set totalAmount(double? value) => setField<double>('total_amount', value);
}

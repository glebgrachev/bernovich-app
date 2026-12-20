import '../database.dart';

class GuestsTable extends SupabaseTable<GuestsRow> {
  @override
  String get tableName => 'guests';

  @override
  GuestsRow createRow(Map<String, dynamic> data) => GuestsRow(data);
}

class GuestsRow extends SupabaseDataRow {
  GuestsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GuestsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String get guestUid => getField<String>('guest_uid')!;
  set guestUid(String value) => setField<String>('guest_uid', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  int get countryId => getField<int>('country_id')!;
  set countryId(int value) => setField<int>('country_id', value);

  String get countryIso => getField<String>('country_iso')!;
  set countryIso(String value) => setField<String>('country_iso', value);

  bool get isMinsk => getField<bool>('is_minsk')!;
  set isMinsk(bool value) => setField<bool>('is_minsk', value);
}

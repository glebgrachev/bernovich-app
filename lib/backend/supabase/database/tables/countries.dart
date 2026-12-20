import '../database.dart';

class CountriesTable extends SupabaseTable<CountriesRow> {
  @override
  String get tableName => 'countries';

  @override
  CountriesRow createRow(Map<String, dynamic> data) => CountriesRow(data);
}

class CountriesRow extends SupabaseDataRow {
  CountriesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CountriesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String get countryName => getField<String>('country_name')!;
  set countryName(String value) => setField<String>('country_name', value);

  String get isoCode => getField<String>('iso_code')!;
  set isoCode(String value) => setField<String>('iso_code', value);

  String get callingCode => getField<String>('calling_code')!;
  set callingCode(String value) => setField<String>('calling_code', value);

  String get mask => getField<String>('mask')!;
  set mask(String value) => setField<String>('mask', value);

  String? get exampleNumber => getField<String>('example_number');
  set exampleNumber(String? value) => setField<String>('example_number', value);

  String? get flagEmoji => getField<String>('flag_emoji');
  set flagEmoji(String? value) => setField<String>('flag_emoji', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get currencyCode => getField<String>('currency_code');
  set currencyCode(String? value) => setField<String>('currency_code', value);

  bool? get isRussia => getField<bool>('is_russia');
  set isRussia(bool? value) => setField<bool>('is_russia', value);
}

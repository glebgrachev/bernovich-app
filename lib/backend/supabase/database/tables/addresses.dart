import '../database.dart';

class AddressesTable extends SupabaseTable<AddressesRow> {
  @override
  String get tableName => 'addresses';

  @override
  AddressesRow createRow(Map<String, dynamic> data) => AddressesRow(data);
}

class AddressesRow extends SupabaseDataRow {
  AddressesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AddressesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  String? get street => getField<String>('street');
  set street(String? value) => setField<String>('street', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get building => getField<String>('building');
  set building(String? value) => setField<String>('building', value);

  String? get corps => getField<String>('corps');
  set corps(String? value) => setField<String>('corps', value);

  String? get apartament => getField<String>('apartament');
  set apartament(String? value) => setField<String>('apartament', value);

  String? get fullAddress => getField<String>('full_address');
  set fullAddress(String? value) => setField<String>('full_address', value);

  String? get house => getField<String>('house');
  set house(String? value) => setField<String>('house', value);

  double? get lat => getField<double>('lat');
  set lat(double? value) => setField<double>('lat', value);

  double? get lng => getField<double>('lng');
  set lng(double? value) => setField<double>('lng', value);

  String? get stairwell => getField<String>('stairwell');
  set stairwell(String? value) => setField<String>('stairwell', value);

  String? get floor => getField<String>('floor');
  set floor(String? value) => setField<String>('floor', value);

  String? get postCode => getField<String>('post_code');
  set postCode(String? value) => setField<String>('post_code', value);
}

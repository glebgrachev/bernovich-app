import '../database.dart';

class ountryTable extends SupabaseTable<ountryRow> {
  @override
  String get tableName => 'сountry';

  @override
  ountryRow createRow(Map<String, dynamic> data) => ountryRow(data);
}

class ountryRow extends SupabaseDataRow {
  ountryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ountryTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);
}

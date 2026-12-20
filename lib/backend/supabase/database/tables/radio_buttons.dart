import '../database.dart';

class RadioButtonsTable extends SupabaseTable<RadioButtonsRow> {
  @override
  String get tableName => 'radio_buttons';

  @override
  RadioButtonsRow createRow(Map<String, dynamic> data) => RadioButtonsRow(data);
}

class RadioButtonsRow extends SupabaseDataRow {
  RadioButtonsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => RadioButtonsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);
}

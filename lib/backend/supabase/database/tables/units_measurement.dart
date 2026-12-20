import '../database.dart';

class UnitsMeasurementTable extends SupabaseTable<UnitsMeasurementRow> {
  @override
  String get tableName => 'units_measurement';

  @override
  UnitsMeasurementRow createRow(Map<String, dynamic> data) =>
      UnitsMeasurementRow(data);
}

class UnitsMeasurementRow extends SupabaseDataRow {
  UnitsMeasurementRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UnitsMeasurementTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);
}

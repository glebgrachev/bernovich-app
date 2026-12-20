import '../database.dart';

class AdminDataTable extends SupabaseTable<AdminDataRow> {
  @override
  String get tableName => 'admin_data';

  @override
  AdminDataRow createRow(Map<String, dynamic> data) => AdminDataRow(data);
}

class AdminDataRow extends SupabaseDataRow {
  AdminDataRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AdminDataTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);
}

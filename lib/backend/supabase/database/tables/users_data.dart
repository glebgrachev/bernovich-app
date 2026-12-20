import '../database.dart';

class UsersDataTable extends SupabaseTable<UsersDataRow> {
  @override
  String get tableName => 'users_data';

  @override
  UsersDataRow createRow(Map<String, dynamic> data) => UsersDataRow(data);
}

class UsersDataRow extends SupabaseDataRow {
  UsersDataRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsersDataTable();

  String? get firebaseUid => getField<String>('firebase_uid');
  set firebaseUid(String? value) => setField<String>('firebase_uid', value);

  String? get userRole => getField<String>('user_role');
  set userRole(String? value) => setField<String>('user_role', value);
}

import '../database.dart';

class UsersChatTable extends SupabaseTable<UsersChatRow> {
  @override
  String get tableName => 'users_chat';

  @override
  UsersChatRow createRow(Map<String, dynamic> data) => UsersChatRow(data);
}

class UsersChatRow extends SupabaseDataRow {
  UsersChatRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UsersChatTable();

  String? get firebaseUid => getField<String>('firebase_uid');
  set firebaseUid(String? value) => setField<String>('firebase_uid', value);

  String? get fullName => getField<String>('full_name');
  set fullName(String? value) => setField<String>('full_name', value);

  String? get avatarUrl => getField<String>('avatar_url');
  set avatarUrl(String? value) => setField<String>('avatar_url', value);
}

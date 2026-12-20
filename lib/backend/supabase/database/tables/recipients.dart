import '../database.dart';

class RecipientsTable extends SupabaseTable<RecipientsRow> {
  @override
  String get tableName => 'recipients';

  @override
  RecipientsRow createRow(Map<String, dynamic> data) => RecipientsRow(data);
}

class RecipientsRow extends SupabaseDataRow {
  RecipientsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => RecipientsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get surname => getField<String>('surname');
  set surname(String? value) => setField<String>('surname', value);

  String? get lastName => getField<String>('last_name');
  set lastName(String? value) => setField<String>('last_name', value);

  String? get phone => getField<String>('phone');
  set phone(String? value) => setField<String>('phone', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  String? get fullName => getField<String>('full_name');
  set fullName(String? value) => setField<String>('full_name', value);
}

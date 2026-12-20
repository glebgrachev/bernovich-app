import '../database.dart';

class BonusTransactionsTable extends SupabaseTable<BonusTransactionsRow> {
  @override
  String get tableName => 'bonus_transactions';

  @override
  BonusTransactionsRow createRow(Map<String, dynamic> data) =>
      BonusTransactionsRow(data);
}

class BonusTransactionsRow extends SupabaseDataRow {
  BonusTransactionsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => BonusTransactionsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get type => getField<String>('type');
  set type(String? value) => setField<String>('type', value);

  int? get amount => getField<int>('amount');
  set amount(int? value) => setField<int>('amount', value);

  int? get orderId => getField<int>('order_id');
  set orderId(int? value) => setField<int>('order_id', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  DateTime? get expiresAt => getField<DateTime>('expires_at');
  set expiresAt(DateTime? value) => setField<DateTime>('expires_at', value);
}

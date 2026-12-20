import '../database.dart';

class ProPromocodesTable extends SupabaseTable<ProPromocodesRow> {
  @override
  String get tableName => 'pro_promocodes';

  @override
  ProPromocodesRow createRow(Map<String, dynamic> data) =>
      ProPromocodesRow(data);
}

class ProPromocodesRow extends SupabaseDataRow {
  ProPromocodesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ProPromocodesTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get promocode => getField<String>('promocode');
  set promocode(String? value) => setField<String>('promocode', value);

  DateTime? get proEnds => getField<DateTime>('pro_ends');
  set proEnds(DateTime? value) => setField<DateTime>('pro_ends', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get surname => getField<String>('surname');
  set surname(String? value) => setField<String>('surname', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);
}

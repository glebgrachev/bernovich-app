import '../database.dart';

class PromocodesTable extends SupabaseTable<PromocodesRow> {
  @override
  String get tableName => 'promocodes';

  @override
  PromocodesRow createRow(Map<String, dynamic> data) => PromocodesRow(data);
}

class PromocodesRow extends SupabaseDataRow {
  PromocodesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PromocodesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int get discount => getField<int>('discount')!;
  set discount(int value) => setField<int>('discount', value);

  bool get isActive => getField<bool>('is_active')!;
  set isActive(bool value) => setField<bool>('is_active', value);

  DateTime? get dateEnd => getField<DateTime>('date_end');
  set dateEnd(DateTime? value) => setField<DateTime>('date_end', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get categoryId => getField<int>('category_id');
  set categoryId(int? value) => setField<int>('category_id', value);

  String? get code => getField<String>('code');
  set code(String? value) => setField<String>('code', value);

  DateTime? get dateStart => getField<DateTime>('date_start');
  set dateStart(DateTime? value) => setField<DateTime>('date_start', value);

  int? get daysCount => getField<int>('days_count');
  set daysCount(int? value) => setField<int>('days_count', value);

  List<String> get usedBy => getListField<String>('used_by');
  set usedBy(List<String>? value) => setListField<String>('used_by', value);

  String? get bloggerId => getField<String>('blogger_id');
  set bloggerId(String? value) => setField<String>('blogger_id', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  String? get blogerNickname => getField<String>('bloger_nickname');
  set blogerNickname(String? value) =>
      setField<String>('bloger_nickname', value);
}

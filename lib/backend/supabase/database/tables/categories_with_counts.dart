import '../database.dart';

class CategoriesWithCountsTable extends SupabaseTable<CategoriesWithCountsRow> {
  @override
  String get tableName => 'categories_with_counts';

  @override
  CategoriesWithCountsRow createRow(Map<String, dynamic> data) =>
      CategoriesWithCountsRow(data);
}

class CategoriesWithCountsRow extends SupabaseDataRow {
  CategoriesWithCountsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CategoriesWithCountsTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get image => getField<String>('image');
  set image(String? value) => setField<String>('image', value);

  bool? get isActive => getField<bool>('is_active');
  set isActive(bool? value) => setField<bool>('is_active', value);

  int? get subcategoriesCount => getField<int>('subcategories_count');
  set subcategoriesCount(int? value) =>
      setField<int>('subcategories_count', value);

  int? get activeProductCount => getField<int>('active_product_count');
  set activeProductCount(int? value) =>
      setField<int>('active_product_count', value);
}

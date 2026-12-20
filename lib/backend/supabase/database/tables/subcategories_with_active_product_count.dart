import '../database.dart';

class SubcategoriesWithActiveProductCountTable
    extends SupabaseTable<SubcategoriesWithActiveProductCountRow> {
  @override
  String get tableName => 'subcategories_with_active_product_count';

  @override
  SubcategoriesWithActiveProductCountRow createRow(Map<String, dynamic> data) =>
      SubcategoriesWithActiveProductCountRow(data);
}

class SubcategoriesWithActiveProductCountRow extends SupabaseDataRow {
  SubcategoriesWithActiveProductCountRow(Map<String, dynamic> data)
      : super(data);

  @override
  SupabaseTable get table => SubcategoriesWithActiveProductCountTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  int? get category => getField<int>('category');
  set category(int? value) => setField<int>('category', value);

  String? get categoryName => getField<String>('category_name');
  set categoryName(String? value) => setField<String>('category_name', value);

  String? get categoryDisplayName => getField<String>('category_display_name');
  set categoryDisplayName(String? value) =>
      setField<String>('category_display_name', value);

  bool? get isActive => getField<bool>('is_active');
  set isActive(bool? value) => setField<bool>('is_active', value);

  String? get image => getField<String>('image');
  set image(String? value) => setField<String>('image', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  int? get productCount => getField<int>('product_count');
  set productCount(int? value) => setField<int>('product_count', value);
}

import '../database.dart';

class CartItemsLogTable extends SupabaseTable<CartItemsLogRow> {
  @override
  String get tableName => 'cart_items_log';

  @override
  CartItemsLogRow createRow(Map<String, dynamic> data) => CartItemsLogRow(data);
}

class CartItemsLogRow extends SupabaseDataRow {
  CartItemsLogRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CartItemsLogTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int? get cartItemId => getField<int>('cart_item_id');
  set cartItemId(int? value) => setField<int>('cart_item_id', value);

  bool? get oldAddedAsGift => getField<bool>('old_added_as_gift');
  set oldAddedAsGift(bool? value) => setField<bool>('old_added_as_gift', value);

  bool? get newAddedAsGift => getField<bool>('new_added_as_gift');
  set newAddedAsGift(bool? value) => setField<bool>('new_added_as_gift', value);

  DateTime? get changedAt => getField<DateTime>('changed_at');
  set changedAt(DateTime? value) => setField<DateTime>('changed_at', value);
}

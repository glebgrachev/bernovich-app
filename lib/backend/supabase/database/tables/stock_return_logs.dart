import '../database.dart';

class StockReturnLogsTable extends SupabaseTable<StockReturnLogsRow> {
  @override
  String get tableName => 'stock_return_logs';

  @override
  StockReturnLogsRow createRow(Map<String, dynamic> data) =>
      StockReturnLogsRow(data);
}

class StockReturnLogsRow extends SupabaseDataRow {
  StockReturnLogsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => StockReturnLogsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime? get logTime => getField<DateTime>('log_time');
  set logTime(DateTime? value) => setField<DateTime>('log_time', value);

  int get orderId => getField<int>('order_id')!;
  set orderId(int value) => setField<int>('order_id', value);

  int get productId => getField<int>('product_id')!;
  set productId(int value) => setField<int>('product_id', value);

  int get quantity => getField<int>('quantity')!;
  set quantity(int value) => setField<int>('quantity', value);

  String? get message => getField<String>('message');
  set message(String? value) => setField<String>('message', value);
}

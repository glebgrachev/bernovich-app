import '../database.dart';

class TriggerDebugLogsTable extends SupabaseTable<TriggerDebugLogsRow> {
  @override
  String get tableName => 'trigger_debug_logs';

  @override
  TriggerDebugLogsRow createRow(Map<String, dynamic> data) =>
      TriggerDebugLogsRow(data);
}

class TriggerDebugLogsRow extends SupabaseDataRow {
  TriggerDebugLogsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TriggerDebugLogsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String? get logMessage => getField<String>('log_message');
  set logMessage(String? value) => setField<String>('log_message', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}

import '../database.dart';

class CurrencyRatesTable extends SupabaseTable<CurrencyRatesRow> {
  @override
  String get tableName => 'currency_rates';

  @override
  CurrencyRatesRow createRow(Map<String, dynamic> data) =>
      CurrencyRatesRow(data);
}

class CurrencyRatesRow extends SupabaseDataRow {
  CurrencyRatesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CurrencyRatesTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String get currencyCode => getField<String>('currency_code')!;
  set currencyCode(String value) => setField<String>('currency_code', value);

  String get baseCurrency => getField<String>('base_currency')!;
  set baseCurrency(String value) => setField<String>('base_currency', value);

  double get rate => getField<double>('rate')!;
  set rate(double value) => setField<double>('rate', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  DateTime get updatedAt => getField<DateTime>('updated_at')!;
  set updatedAt(DateTime value) => setField<DateTime>('updated_at', value);
}

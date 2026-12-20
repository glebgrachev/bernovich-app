import '../database.dart';

class AboutServiceTable extends SupabaseTable<AboutServiceRow> {
  @override
  String get tableName => 'about_service';

  @override
  AboutServiceRow createRow(Map<String, dynamic> data) => AboutServiceRow(data);
}

class AboutServiceRow extends SupabaseDataRow {
  AboutServiceRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AboutServiceTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get aboutCompany => getField<String>('aboutCompany');
  set aboutCompany(String? value) => setField<String>('aboutCompany', value);

  String? get contactEmail => getField<String>('contactEmail');
  set contactEmail(String? value) => setField<String>('contactEmail', value);

  String? get contactPhone => getField<String>('contactPhone');
  set contactPhone(String? value) => setField<String>('contactPhone', value);

  String? get offer => getField<String>('offer');
  set offer(String? value) => setField<String>('offer', value);

  String? get privacyPolicy => getField<String>('privacyPolicy');
  set privacyPolicy(String? value) => setField<String>('privacyPolicy', value);

  double? get number => getField<double>('number');
  set number(double? value) => setField<double>('number', value);

  String? get userAgreement => getField<String>('user_agreement');
  set userAgreement(String? value) => setField<String>('user_agreement', value);

  String? get delivery => getField<String>('delivery');
  set delivery(String? value) => setField<String>('delivery', value);

  String? get returnField => getField<String>('return');
  set returnField(String? value) => setField<String>('return', value);

  String? get fundsReturn => getField<String>('funds_return');
  set fundsReturn(String? value) => setField<String>('funds_return', value);

  String? get paymentTypes => getField<String>('payment_types');
  set paymentTypes(String? value) => setField<String>('payment_types', value);

  String? get paymentContacts => getField<String>('payment_contacts');
  set paymentContacts(String? value) =>
      setField<String>('payment_contacts', value);

  String? get bankDetails => getField<String>('bank_details');
  set bankDetails(String? value) => setField<String>('bank_details', value);

  String? get bonusProgram => getField<String>('bonus_program');
  set bonusProgram(String? value) => setField<String>('bonus_program', value);

  String? get bonusPro => getField<String>('bonus_pro');
  set bonusPro(String? value) => setField<String>('bonus_pro', value);

  String? get referalProgram => getField<String>('referal_program');
  set referalProgram(String? value) =>
      setField<String>('referal_program', value);

  String? get proOffer => getField<String>('pro_offer');
  set proOffer(String? value) => setField<String>('pro_offer', value);

  String? get proAdvantages => getField<String>('pro_advantages');
  set proAdvantages(String? value) => setField<String>('pro_advantages', value);
}

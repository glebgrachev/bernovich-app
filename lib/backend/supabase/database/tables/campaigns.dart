import '../database.dart';

class CampaignsTable extends SupabaseTable<CampaignsRow> {
  @override
  String get tableName => 'campaigns';

  @override
  CampaignsRow createRow(Map<String, dynamic> data) => CampaignsRow(data);
}

class CampaignsRow extends SupabaseDataRow {
  CampaignsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CampaignsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);

  DateTime? get sentAt => getField<DateTime>('sent_at');
  set sentAt(DateTime? value) => setField<DateTime>('sent_at', value);

  String get subject => getField<String>('subject')!;
  set subject(String value) => setField<String>('subject', value);

  String get htmlContent => getField<String>('html_content')!;
  set htmlContent(String value) => setField<String>('html_content', value);

  String get fromEmail => getField<String>('from_email')!;
  set fromEmail(String value) => setField<String>('from_email', value);

  List<String> get recipients => getListField<String>('recipients');
  set recipients(List<String> value) =>
      setListField<String>('recipients', value);

  String? get resendId => getField<String>('resend_id');
  set resendId(String? value) => setField<String>('resend_id', value);

  bool? get isEmail => getField<bool>('is_email');
  set isEmail(bool? value) => setField<bool>('is_email', value);

  bool? get isPush => getField<bool>('is_push');
  set isPush(bool? value) => setField<bool>('is_push', value);

  String? get campaignType => getField<String>('campaign_type');
  set campaignType(String? value) => setField<String>('campaign_type', value);
}

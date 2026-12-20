import '../database.dart';

class PromoBloggersTable extends SupabaseTable<PromoBloggersRow> {
  @override
  String get tableName => 'promo_bloggers';

  @override
  PromoBloggersRow createRow(Map<String, dynamic> data) =>
      PromoBloggersRow(data);
}

class PromoBloggersRow extends SupabaseDataRow {
  PromoBloggersRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PromoBloggersTable();

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get promocode => getField<String>('promocode');
  set promocode(String? value) => setField<String>('promocode', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  String? get surname => getField<String>('surname');
  set surname(String? value) => setField<String>('surname', value);

  String? get nickName => getField<String>('nick_name');
  set nickName(String? value) => setField<String>('nick_name', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  bool? get blogger => getField<bool>('blogger');
  set blogger(bool? value) => setField<bool>('blogger', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get youtubeUrl => getField<String>('youtube_url');
  set youtubeUrl(String? value) => setField<String>('youtube_url', value);

  String? get vkUrl => getField<String>('vk_url');
  set vkUrl(String? value) => setField<String>('vk_url', value);

  String? get instagramUrl => getField<String>('instagram_url');
  set instagramUrl(String? value) => setField<String>('instagram_url', value);

  String? get telegramUrl => getField<String>('telegram_url');
  set telegramUrl(String? value) => setField<String>('telegram_url', value);
}

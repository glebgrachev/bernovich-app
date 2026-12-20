import '../database.dart';

class BloggerApplicationsTable extends SupabaseTable<BloggerApplicationsRow> {
  @override
  String get tableName => 'blogger_applications';

  @override
  BloggerApplicationsRow createRow(Map<String, dynamic> data) =>
      BloggerApplicationsRow(data);
}

class BloggerApplicationsRow extends SupabaseDataRow {
  BloggerApplicationsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => BloggerApplicationsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  bool get aproved => getField<bool>('aproved')!;
  set aproved(bool value) => setField<bool>('aproved', value);

  String get displayName => getField<String>('display_name')!;
  set displayName(String value) => setField<String>('display_name', value);

  String? get nickname => getField<String>('nickname');
  set nickname(String? value) => setField<String>('nickname', value);

  String? get phone => getField<String>('phone');
  set phone(String? value) => setField<String>('phone', value);

  String? get promocode => getField<String>('promocode');
  set promocode(String? value) => setField<String>('promocode', value);

  String? get youtubeUrl => getField<String>('youtube_url');
  set youtubeUrl(String? value) => setField<String>('youtube_url', value);

  String? get vkUrl => getField<String>('vk_url');
  set vkUrl(String? value) => setField<String>('vk_url', value);

  String? get instagramUrl => getField<String>('instagram_url');
  set instagramUrl(String? value) => setField<String>('instagram_url', value);

  String? get telegramUrl => getField<String>('telegram_url');
  set telegramUrl(String? value) => setField<String>('telegram_url', value);

  String? get otherUrl1 => getField<String>('other_url_1');
  set otherUrl1(String? value) => setField<String>('other_url_1', value);

  String? get otherUrl2 => getField<String>('other_url_2');
  set otherUrl2(String? value) => setField<String>('other_url_2', value);

  String? get country => getField<String>('country');
  set country(String? value) => setField<String>('country', value);
}

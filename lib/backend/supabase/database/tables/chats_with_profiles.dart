import '../database.dart';

class ChatsWithProfilesTable extends SupabaseTable<ChatsWithProfilesRow> {
  @override
  String get tableName => 'chats_with_profiles';

  @override
  ChatsWithProfilesRow createRow(Map<String, dynamic> data) =>
      ChatsWithProfilesRow(data);
}

class ChatsWithProfilesRow extends SupabaseDataRow {
  ChatsWithProfilesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ChatsWithProfilesTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get userA => getField<String>('user_a');
  set userA(String? value) => setField<String>('user_a', value);

  String? get userB => getField<String>('user_b');
  set userB(String? value) => setField<String>('user_b', value);

  String? get lastMessage => getField<String>('last_message');
  set lastMessage(String? value) => setField<String>('last_message', value);

  DateTime? get lastMessageTime => getField<DateTime>('last_message_time');
  set lastMessageTime(DateTime? value) =>
      setField<DateTime>('last_message_time', value);

  String? get lastMessageSentBy => getField<String>('last_message_sent_by');
  set lastMessageSentBy(String? value) =>
      setField<String>('last_message_sent_by', value);

  int? get groupChatId => getField<int>('group_chat_id');
  set groupChatId(int? value) => setField<int>('group_chat_id', value);

  List<String> get users => getListField<String>('users');
  set users(List<String>? value) => setListField<String>('users', value);

  List<String> get lastMsgSeenBy => getListField<String>('last_msg_seen_by');
  set lastMsgSeenBy(List<String>? value) =>
      setListField<String>('last_msg_seen_by', value);

  String? get userName => getField<String>('user_name');
  set userName(String? value) => setField<String>('user_name', value);

  String? get userSurname => getField<String>('user_surname');
  set userSurname(String? value) => setField<String>('user_surname', value);

  String? get userAvatar => getField<String>('user_avatar');
  set userAvatar(String? value) => setField<String>('user_avatar', value);

  String? get adminName => getField<String>('admin_name');
  set adminName(String? value) => setField<String>('admin_name', value);

  String? get adminSurname => getField<String>('admin_surname');
  set adminSurname(String? value) => setField<String>('admin_surname', value);

  String? get adminAvatar => getField<String>('admin_avatar');
  set adminAvatar(String? value) => setField<String>('admin_avatar', value);
}

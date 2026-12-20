import '../database.dart';

class ChatsTable extends SupabaseTable<ChatsRow> {
  @override
  String get tableName => 'chats';

  @override
  ChatsRow createRow(Map<String, dynamic> data) => ChatsRow(data);
}

class ChatsRow extends SupabaseDataRow {
  ChatsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ChatsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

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
}

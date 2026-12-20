import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "surname" field.
  String? _surname;
  String get surname => _surname ?? '';
  bool hasSurname() => _surname != null;

  // "birthday" field.
  DateTime? _birthday;
  DateTime? get birthday => _birthday;
  bool hasBirthday() => _birthday != null;

  // "user_role" field.
  UserRole? _userRole;
  UserRole? get userRole => _userRole;
  bool hasUserRole() => _userRole != null;

  // "last_active_time" field.
  DateTime? _lastActiveTime;
  DateTime? get lastActiveTime => _lastActiveTime;
  bool hasLastActiveTime() => _lastActiveTime != null;

  // "disabled" field.
  bool? _disabled;
  bool get disabled => _disabled ?? false;
  bool hasDisabled() => _disabled != null;

  // "pro" field.
  bool? _pro;
  bool get pro => _pro ?? false;
  bool hasPro() => _pro != null;

  // "pro_ends" field.
  DateTime? _proEnds;
  DateTime? get proEnds => _proEnds;
  bool hasProEnds() => _proEnds != null;

  // "blogger" field.
  bool? _blogger;
  bool get blogger => _blogger ?? false;
  bool hasBlogger() => _blogger != null;

  // "isMinsk" field.
  bool? _isMinsk;
  bool get isMinsk => _isMinsk ?? false;
  bool hasIsMinsk() => _isMinsk != null;

  // "country_id" field.
  int? _countryId;
  int get countryId => _countryId ?? 0;
  bool hasCountryId() => _countryId != null;

  // "country_iso" field.
  String? _countryIso;
  String get countryIso => _countryIso ?? '';
  bool hasCountryIso() => _countryIso != null;

  // "bonuses" field.
  int? _bonuses;
  int get bonuses => _bonuses ?? 0;
  bool hasBonuses() => _bonuses != null;

  // "nick_name" field.
  String? _nickName;
  String get nickName => _nickName ?? '';
  bool hasNickName() => _nickName != null;

  // "bloger_promocode" field.
  String? _blogerPromocode;
  String get blogerPromocode => _blogerPromocode ?? '';
  bool hasBlogerPromocode() => _blogerPromocode != null;

  // "youtube_url" field.
  String? _youtubeUrl;
  String get youtubeUrl => _youtubeUrl ?? '';
  bool hasYoutubeUrl() => _youtubeUrl != null;

  // "vk_url" field.
  String? _vkUrl;
  String get vkUrl => _vkUrl ?? '';
  bool hasVkUrl() => _vkUrl != null;

  // "instagram_url" field.
  String? _instagramUrl;
  String get instagramUrl => _instagramUrl ?? '';
  bool hasInstagramUrl() => _instagramUrl != null;

  // "telegram_url" field.
  String? _telegramUrl;
  String get telegramUrl => _telegramUrl ?? '';
  bool hasTelegramUrl() => _telegramUrl != null;

  // "other_url_1" field.
  String? _otherUrl1;
  String get otherUrl1 => _otherUrl1 ?? '';
  bool hasOtherUrl1() => _otherUrl1 != null;

  // "other_url_2" field.
  String? _otherUrl2;
  String get otherUrl2 => _otherUrl2 ?? '';
  bool hasOtherUrl2() => _otherUrl2 != null;

  // "pro_promocode" field.
  String? _proPromocode;
  String get proPromocode => _proPromocode ?? '';
  bool hasProPromocode() => _proPromocode != null;

  // "last_name" field.
  String? _lastName;
  String get lastName => _lastName ?? '';
  bool hasLastName() => _lastName != null;

  // "allow_notifications" field.
  bool? _allowNotifications;
  bool get allowNotifications => _allowNotifications ?? false;
  bool hasAllowNotifications() => _allowNotifications != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _surname = snapshotData['surname'] as String?;
    _birthday = snapshotData['birthday'] as DateTime?;
    _userRole = snapshotData['user_role'] is UserRole
        ? snapshotData['user_role']
        : deserializeEnum<UserRole>(snapshotData['user_role']);
    _lastActiveTime = snapshotData['last_active_time'] as DateTime?;
    _disabled = snapshotData['disabled'] as bool?;
    _pro = snapshotData['pro'] as bool?;
    _proEnds = snapshotData['pro_ends'] as DateTime?;
    _blogger = snapshotData['blogger'] as bool?;
    _isMinsk = snapshotData['isMinsk'] as bool?;
    _countryId = castToType<int>(snapshotData['country_id']);
    _countryIso = snapshotData['country_iso'] as String?;
    _bonuses = castToType<int>(snapshotData['bonuses']);
    _nickName = snapshotData['nick_name'] as String?;
    _blogerPromocode = snapshotData['bloger_promocode'] as String?;
    _youtubeUrl = snapshotData['youtube_url'] as String?;
    _vkUrl = snapshotData['vk_url'] as String?;
    _instagramUrl = snapshotData['instagram_url'] as String?;
    _telegramUrl = snapshotData['telegram_url'] as String?;
    _otherUrl1 = snapshotData['other_url_1'] as String?;
    _otherUrl2 = snapshotData['other_url_2'] as String?;
    _proPromocode = snapshotData['pro_promocode'] as String?;
    _lastName = snapshotData['last_name'] as String?;
    _allowNotifications = snapshotData['allow_notifications'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? surname,
  DateTime? birthday,
  UserRole? userRole,
  DateTime? lastActiveTime,
  bool? disabled,
  bool? pro,
  DateTime? proEnds,
  bool? blogger,
  bool? isMinsk,
  int? countryId,
  String? countryIso,
  int? bonuses,
  String? nickName,
  String? blogerPromocode,
  String? youtubeUrl,
  String? vkUrl,
  String? instagramUrl,
  String? telegramUrl,
  String? otherUrl1,
  String? otherUrl2,
  String? proPromocode,
  String? lastName,
  bool? allowNotifications,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'surname': surname,
      'birthday': birthday,
      'user_role': userRole,
      'last_active_time': lastActiveTime,
      'disabled': disabled,
      'pro': pro,
      'pro_ends': proEnds,
      'blogger': blogger,
      'isMinsk': isMinsk,
      'country_id': countryId,
      'country_iso': countryIso,
      'bonuses': bonuses,
      'nick_name': nickName,
      'bloger_promocode': blogerPromocode,
      'youtube_url': youtubeUrl,
      'vk_url': vkUrl,
      'instagram_url': instagramUrl,
      'telegram_url': telegramUrl,
      'other_url_1': otherUrl1,
      'other_url_2': otherUrl2,
      'pro_promocode': proPromocode,
      'last_name': lastName,
      'allow_notifications': allowNotifications,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.surname == e2?.surname &&
        e1?.birthday == e2?.birthday &&
        e1?.userRole == e2?.userRole &&
        e1?.lastActiveTime == e2?.lastActiveTime &&
        e1?.disabled == e2?.disabled &&
        e1?.pro == e2?.pro &&
        e1?.proEnds == e2?.proEnds &&
        e1?.blogger == e2?.blogger &&
        e1?.isMinsk == e2?.isMinsk &&
        e1?.countryId == e2?.countryId &&
        e1?.countryIso == e2?.countryIso &&
        e1?.bonuses == e2?.bonuses &&
        e1?.nickName == e2?.nickName &&
        e1?.blogerPromocode == e2?.blogerPromocode &&
        e1?.youtubeUrl == e2?.youtubeUrl &&
        e1?.vkUrl == e2?.vkUrl &&
        e1?.instagramUrl == e2?.instagramUrl &&
        e1?.telegramUrl == e2?.telegramUrl &&
        e1?.otherUrl1 == e2?.otherUrl1 &&
        e1?.otherUrl2 == e2?.otherUrl2 &&
        e1?.proPromocode == e2?.proPromocode &&
        e1?.lastName == e2?.lastName &&
        e1?.allowNotifications == e2?.allowNotifications;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.surname,
        e?.birthday,
        e?.userRole,
        e?.lastActiveTime,
        e?.disabled,
        e?.pro,
        e?.proEnds,
        e?.blogger,
        e?.isMinsk,
        e?.countryId,
        e?.countryIso,
        e?.bonuses,
        e?.nickName,
        e?.blogerPromocode,
        e?.youtubeUrl,
        e?.vkUrl,
        e?.instagramUrl,
        e?.telegramUrl,
        e?.otherUrl1,
        e?.otherUrl2,
        e?.proPromocode,
        e?.lastName,
        e?.allowNotifications
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}

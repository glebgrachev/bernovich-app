// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class UserLocationStruct extends FFFirebaseStruct {
  UserLocationStruct({
    int? countryId,
    String? isoCode,
    bool? isMinsk,
    String? countryName,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _countryId = countryId,
        _isoCode = isoCode,
        _isMinsk = isMinsk,
        _countryName = countryName,
        super(firestoreUtilData);

  // "country_id" field.
  int? _countryId;
  int get countryId => _countryId ?? 0;
  set countryId(int? val) => _countryId = val;

  void incrementCountryId(int amount) => countryId = countryId + amount;

  bool hasCountryId() => _countryId != null;

  // "iso_code" field.
  String? _isoCode;
  String get isoCode => _isoCode ?? '';
  set isoCode(String? val) => _isoCode = val;

  bool hasIsoCode() => _isoCode != null;

  // "is_minsk" field.
  bool? _isMinsk;
  bool get isMinsk => _isMinsk ?? false;
  set isMinsk(bool? val) => _isMinsk = val;

  bool hasIsMinsk() => _isMinsk != null;

  // "country_name" field.
  String? _countryName;
  String get countryName => _countryName ?? '';
  set countryName(String? val) => _countryName = val;

  bool hasCountryName() => _countryName != null;

  static UserLocationStruct fromMap(Map<String, dynamic> data) =>
      UserLocationStruct(
        countryId: castToType<int>(data['country_id']),
        isoCode: data['iso_code'] as String?,
        isMinsk: data['is_minsk'] as bool?,
        countryName: data['country_name'] as String?,
      );

  static UserLocationStruct? maybeFromMap(dynamic data) => data is Map
      ? UserLocationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'country_id': _countryId,
        'iso_code': _isoCode,
        'is_minsk': _isMinsk,
        'country_name': _countryName,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'country_id': serializeParam(
          _countryId,
          ParamType.int,
        ),
        'iso_code': serializeParam(
          _isoCode,
          ParamType.String,
        ),
        'is_minsk': serializeParam(
          _isMinsk,
          ParamType.bool,
        ),
        'country_name': serializeParam(
          _countryName,
          ParamType.String,
        ),
      }.withoutNulls;

  static UserLocationStruct fromSerializableMap(Map<String, dynamic> data) =>
      UserLocationStruct(
        countryId: deserializeParam(
          data['country_id'],
          ParamType.int,
          false,
        ),
        isoCode: deserializeParam(
          data['iso_code'],
          ParamType.String,
          false,
        ),
        isMinsk: deserializeParam(
          data['is_minsk'],
          ParamType.bool,
          false,
        ),
        countryName: deserializeParam(
          data['country_name'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'UserLocationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UserLocationStruct &&
        countryId == other.countryId &&
        isoCode == other.isoCode &&
        isMinsk == other.isMinsk &&
        countryName == other.countryName;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([countryId, isoCode, isMinsk, countryName]);
}

UserLocationStruct createUserLocationStruct({
  int? countryId,
  String? isoCode,
  bool? isMinsk,
  String? countryName,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    UserLocationStruct(
      countryId: countryId,
      isoCode: isoCode,
      isMinsk: isMinsk,
      countryName: countryName,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

UserLocationStruct? updateUserLocationStruct(
  UserLocationStruct? userLocation, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    userLocation
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addUserLocationStructData(
  Map<String, dynamic> firestoreData,
  UserLocationStruct? userLocation,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (userLocation == null) {
    return;
  }
  if (userLocation.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && userLocation.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final userLocationData =
      getUserLocationFirestoreData(userLocation, forFieldValue);
  final nestedData =
      userLocationData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = userLocation.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getUserLocationFirestoreData(
  UserLocationStruct? userLocation, [
  bool forFieldValue = false,
]) {
  if (userLocation == null) {
    return {};
  }
  final firestoreData = mapToFirestore(userLocation.toMap());

  // Add any Firestore field values
  mapToFirestore(userLocation.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getUserLocationListFirestoreData(
  List<UserLocationStruct>? userLocations,
) =>
    userLocations?.map((e) => getUserLocationFirestoreData(e, true)).toList() ??
    [];

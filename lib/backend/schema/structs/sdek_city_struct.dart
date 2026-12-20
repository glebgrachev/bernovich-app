// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SdekCityStruct extends FFFirebaseStruct {
  SdekCityStruct({
    String? cityUuid,
    int? code,
    String? fullName,
    String? countryCode,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _cityUuid = cityUuid,
        _code = code,
        _fullName = fullName,
        _countryCode = countryCode,
        super(firestoreUtilData);

  // "city_uuid" field.
  String? _cityUuid;
  String get cityUuid => _cityUuid ?? '';
  set cityUuid(String? val) => _cityUuid = val;

  bool hasCityUuid() => _cityUuid != null;

  // "code" field.
  int? _code;
  int get code => _code ?? 0;
  set code(int? val) => _code = val;

  void incrementCode(int amount) => code = code + amount;

  bool hasCode() => _code != null;

  // "full_name" field.
  String? _fullName;
  String get fullName => _fullName ?? '';
  set fullName(String? val) => _fullName = val;

  bool hasFullName() => _fullName != null;

  // "country_code" field.
  String? _countryCode;
  String get countryCode => _countryCode ?? '';
  set countryCode(String? val) => _countryCode = val;

  bool hasCountryCode() => _countryCode != null;

  static SdekCityStruct fromMap(Map<String, dynamic> data) => SdekCityStruct(
        cityUuid: data['city_uuid'] as String?,
        code: castToType<int>(data['code']),
        fullName: data['full_name'] as String?,
        countryCode: data['country_code'] as String?,
      );

  static SdekCityStruct? maybeFromMap(dynamic data) =>
      data is Map ? SdekCityStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'city_uuid': _cityUuid,
        'code': _code,
        'full_name': _fullName,
        'country_code': _countryCode,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'city_uuid': serializeParam(
          _cityUuid,
          ParamType.String,
        ),
        'code': serializeParam(
          _code,
          ParamType.int,
        ),
        'full_name': serializeParam(
          _fullName,
          ParamType.String,
        ),
        'country_code': serializeParam(
          _countryCode,
          ParamType.String,
        ),
      }.withoutNulls;

  static SdekCityStruct fromSerializableMap(Map<String, dynamic> data) =>
      SdekCityStruct(
        cityUuid: deserializeParam(
          data['city_uuid'],
          ParamType.String,
          false,
        ),
        code: deserializeParam(
          data['code'],
          ParamType.int,
          false,
        ),
        fullName: deserializeParam(
          data['full_name'],
          ParamType.String,
          false,
        ),
        countryCode: deserializeParam(
          data['country_code'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SdekCityStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SdekCityStruct &&
        cityUuid == other.cityUuid &&
        code == other.code &&
        fullName == other.fullName &&
        countryCode == other.countryCode;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([cityUuid, code, fullName, countryCode]);
}

SdekCityStruct createSdekCityStruct({
  String? cityUuid,
  int? code,
  String? fullName,
  String? countryCode,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SdekCityStruct(
      cityUuid: cityUuid,
      code: code,
      fullName: fullName,
      countryCode: countryCode,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SdekCityStruct? updateSdekCityStruct(
  SdekCityStruct? sdekCity, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    sdekCity
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSdekCityStructData(
  Map<String, dynamic> firestoreData,
  SdekCityStruct? sdekCity,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (sdekCity == null) {
    return;
  }
  if (sdekCity.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && sdekCity.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final sdekCityData = getSdekCityFirestoreData(sdekCity, forFieldValue);
  final nestedData = sdekCityData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = sdekCity.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSdekCityFirestoreData(
  SdekCityStruct? sdekCity, [
  bool forFieldValue = false,
]) {
  if (sdekCity == null) {
    return {};
  }
  final firestoreData = mapToFirestore(sdekCity.toMap());

  // Add any Firestore field values
  mapToFirestore(sdekCity.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSdekCityListFirestoreData(
  List<SdekCityStruct>? sdekCitys,
) =>
    sdekCitys?.map((e) => getSdekCityFirestoreData(e, true)).toList() ?? [];

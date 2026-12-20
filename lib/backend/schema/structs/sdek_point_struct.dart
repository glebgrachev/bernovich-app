// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class SdekPointStruct extends FFFirebaseStruct {
  SdekPointStruct({
    String? code,
    String? name,
    String? uuid,
    int? cityCode,
    String? city,
    String? address,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _code = code,
        _name = name,
        _uuid = uuid,
        _cityCode = cityCode,
        _city = city,
        _address = address,
        super(firestoreUtilData);

  // "code" field.
  String? _code;
  String get code => _code ?? '';
  set code(String? val) => _code = val;

  bool hasCode() => _code != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "uuid" field.
  String? _uuid;
  String get uuid => _uuid ?? '';
  set uuid(String? val) => _uuid = val;

  bool hasUuid() => _uuid != null;

  // "city_code" field.
  int? _cityCode;
  int get cityCode => _cityCode ?? 0;
  set cityCode(int? val) => _cityCode = val;

  void incrementCityCode(int amount) => cityCode = cityCode + amount;

  bool hasCityCode() => _cityCode != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  // "address" field.
  String? _address;
  String get address => _address ?? '';
  set address(String? val) => _address = val;

  bool hasAddress() => _address != null;

  static SdekPointStruct fromMap(Map<String, dynamic> data) => SdekPointStruct(
        code: data['code'] as String?,
        name: data['name'] as String?,
        uuid: data['uuid'] as String?,
        cityCode: castToType<int>(data['city_code']),
        city: data['city'] as String?,
        address: data['address'] as String?,
      );

  static SdekPointStruct? maybeFromMap(dynamic data) => data is Map
      ? SdekPointStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'code': _code,
        'name': _name,
        'uuid': _uuid,
        'city_code': _cityCode,
        'city': _city,
        'address': _address,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'code': serializeParam(
          _code,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'uuid': serializeParam(
          _uuid,
          ParamType.String,
        ),
        'city_code': serializeParam(
          _cityCode,
          ParamType.int,
        ),
        'city': serializeParam(
          _city,
          ParamType.String,
        ),
        'address': serializeParam(
          _address,
          ParamType.String,
        ),
      }.withoutNulls;

  static SdekPointStruct fromSerializableMap(Map<String, dynamic> data) =>
      SdekPointStruct(
        code: deserializeParam(
          data['code'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        uuid: deserializeParam(
          data['uuid'],
          ParamType.String,
          false,
        ),
        cityCode: deserializeParam(
          data['city_code'],
          ParamType.int,
          false,
        ),
        city: deserializeParam(
          data['city'],
          ParamType.String,
          false,
        ),
        address: deserializeParam(
          data['address'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SdekPointStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SdekPointStruct &&
        code == other.code &&
        name == other.name &&
        uuid == other.uuid &&
        cityCode == other.cityCode &&
        city == other.city &&
        address == other.address;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([code, name, uuid, cityCode, city, address]);
}

SdekPointStruct createSdekPointStruct({
  String? code,
  String? name,
  String? uuid,
  int? cityCode,
  String? city,
  String? address,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    SdekPointStruct(
      code: code,
      name: name,
      uuid: uuid,
      cityCode: cityCode,
      city: city,
      address: address,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

SdekPointStruct? updateSdekPointStruct(
  SdekPointStruct? sdekPoint, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    sdekPoint
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addSdekPointStructData(
  Map<String, dynamic> firestoreData,
  SdekPointStruct? sdekPoint,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (sdekPoint == null) {
    return;
  }
  if (sdekPoint.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && sdekPoint.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final sdekPointData = getSdekPointFirestoreData(sdekPoint, forFieldValue);
  final nestedData = sdekPointData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = sdekPoint.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getSdekPointFirestoreData(
  SdekPointStruct? sdekPoint, [
  bool forFieldValue = false,
]) {
  if (sdekPoint == null) {
    return {};
  }
  final firestoreData = mapToFirestore(sdekPoint.toMap());

  // Add any Firestore field values
  mapToFirestore(sdekPoint.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getSdekPointListFirestoreData(
  List<SdekPointStruct>? sdekPoints,
) =>
    sdekPoints?.map((e) => getSdekPointFirestoreData(e, true)).toList() ?? [];

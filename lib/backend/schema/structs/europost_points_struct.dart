// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class EuropostPointsStruct extends FFFirebaseStruct {
  EuropostPointsStruct({
    String? warehouseId,
    String? warehouseName,
    String? longitude,
    String? latitude,
    String? address1Id,
    String? info1,
    String? address7Id,
    String? address7Name,
    String? isNew,
    String? note,
    String? address6Id,
    String? address6Name,
    String? address5Id,
    String? address5NamePrefix,
    String? address5Name,
    String? address4NamePrefix,
    String? address4Name,
    String? address3Name,
    String? warehouseWeightLimit,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _warehouseId = warehouseId,
        _warehouseName = warehouseName,
        _longitude = longitude,
        _latitude = latitude,
        _address1Id = address1Id,
        _info1 = info1,
        _address7Id = address7Id,
        _address7Name = address7Name,
        _isNew = isNew,
        _note = note,
        _address6Id = address6Id,
        _address6Name = address6Name,
        _address5Id = address5Id,
        _address5NamePrefix = address5NamePrefix,
        _address5Name = address5Name,
        _address4NamePrefix = address4NamePrefix,
        _address4Name = address4Name,
        _address3Name = address3Name,
        _warehouseWeightLimit = warehouseWeightLimit,
        super(firestoreUtilData);

  // "WarehouseId" field.
  String? _warehouseId;
  String get warehouseId => _warehouseId ?? '';
  set warehouseId(String? val) => _warehouseId = val;

  bool hasWarehouseId() => _warehouseId != null;

  // "WarehouseName" field.
  String? _warehouseName;
  String get warehouseName => _warehouseName ?? '';
  set warehouseName(String? val) => _warehouseName = val;

  bool hasWarehouseName() => _warehouseName != null;

  // "Longitude" field.
  String? _longitude;
  String get longitude => _longitude ?? '';
  set longitude(String? val) => _longitude = val;

  bool hasLongitude() => _longitude != null;

  // "Latitude" field.
  String? _latitude;
  String get latitude => _latitude ?? '';
  set latitude(String? val) => _latitude = val;

  bool hasLatitude() => _latitude != null;

  // "Address1Id" field.
  String? _address1Id;
  String get address1Id => _address1Id ?? '';
  set address1Id(String? val) => _address1Id = val;

  bool hasAddress1Id() => _address1Id != null;

  // "Info1" field.
  String? _info1;
  String get info1 => _info1 ?? '';
  set info1(String? val) => _info1 = val;

  bool hasInfo1() => _info1 != null;

  // "Address7Id" field.
  String? _address7Id;
  String get address7Id => _address7Id ?? '';
  set address7Id(String? val) => _address7Id = val;

  bool hasAddress7Id() => _address7Id != null;

  // "Address7Name" field.
  String? _address7Name;
  String get address7Name => _address7Name ?? '';
  set address7Name(String? val) => _address7Name = val;

  bool hasAddress7Name() => _address7Name != null;

  // "isNew" field.
  String? _isNew;
  String get isNew => _isNew ?? '';
  set isNew(String? val) => _isNew = val;

  bool hasIsNew() => _isNew != null;

  // "Note" field.
  String? _note;
  String get note => _note ?? '';
  set note(String? val) => _note = val;

  bool hasNote() => _note != null;

  // "Address6Id" field.
  String? _address6Id;
  String get address6Id => _address6Id ?? '';
  set address6Id(String? val) => _address6Id = val;

  bool hasAddress6Id() => _address6Id != null;

  // "Address6Name" field.
  String? _address6Name;
  String get address6Name => _address6Name ?? '';
  set address6Name(String? val) => _address6Name = val;

  bool hasAddress6Name() => _address6Name != null;

  // "Address5Id" field.
  String? _address5Id;
  String get address5Id => _address5Id ?? '';
  set address5Id(String? val) => _address5Id = val;

  bool hasAddress5Id() => _address5Id != null;

  // "Address5NamePrefix" field.
  String? _address5NamePrefix;
  String get address5NamePrefix => _address5NamePrefix ?? '';
  set address5NamePrefix(String? val) => _address5NamePrefix = val;

  bool hasAddress5NamePrefix() => _address5NamePrefix != null;

  // "Address5Name" field.
  String? _address5Name;
  String get address5Name => _address5Name ?? '';
  set address5Name(String? val) => _address5Name = val;

  bool hasAddress5Name() => _address5Name != null;

  // "Address4NamePrefix" field.
  String? _address4NamePrefix;
  String get address4NamePrefix => _address4NamePrefix ?? '';
  set address4NamePrefix(String? val) => _address4NamePrefix = val;

  bool hasAddress4NamePrefix() => _address4NamePrefix != null;

  // "Address4Name" field.
  String? _address4Name;
  String get address4Name => _address4Name ?? '';
  set address4Name(String? val) => _address4Name = val;

  bool hasAddress4Name() => _address4Name != null;

  // "Address3Name" field.
  String? _address3Name;
  String get address3Name => _address3Name ?? '';
  set address3Name(String? val) => _address3Name = val;

  bool hasAddress3Name() => _address3Name != null;

  // "WarehouseWeightLimit" field.
  String? _warehouseWeightLimit;
  String get warehouseWeightLimit => _warehouseWeightLimit ?? '';
  set warehouseWeightLimit(String? val) => _warehouseWeightLimit = val;

  bool hasWarehouseWeightLimit() => _warehouseWeightLimit != null;

  static EuropostPointsStruct fromMap(Map<String, dynamic> data) =>
      EuropostPointsStruct(
        warehouseId: data['WarehouseId'] as String?,
        warehouseName: data['WarehouseName'] as String?,
        longitude: data['Longitude'] as String?,
        latitude: data['Latitude'] as String?,
        address1Id: data['Address1Id'] as String?,
        info1: data['Info1'] as String?,
        address7Id: data['Address7Id'] as String?,
        address7Name: data['Address7Name'] as String?,
        isNew: data['isNew'] as String?,
        note: data['Note'] as String?,
        address6Id: data['Address6Id'] as String?,
        address6Name: data['Address6Name'] as String?,
        address5Id: data['Address5Id'] as String?,
        address5NamePrefix: data['Address5NamePrefix'] as String?,
        address5Name: data['Address5Name'] as String?,
        address4NamePrefix: data['Address4NamePrefix'] as String?,
        address4Name: data['Address4Name'] as String?,
        address3Name: data['Address3Name'] as String?,
        warehouseWeightLimit: data['WarehouseWeightLimit'] as String?,
      );

  static EuropostPointsStruct? maybeFromMap(dynamic data) => data is Map
      ? EuropostPointsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'WarehouseId': _warehouseId,
        'WarehouseName': _warehouseName,
        'Longitude': _longitude,
        'Latitude': _latitude,
        'Address1Id': _address1Id,
        'Info1': _info1,
        'Address7Id': _address7Id,
        'Address7Name': _address7Name,
        'isNew': _isNew,
        'Note': _note,
        'Address6Id': _address6Id,
        'Address6Name': _address6Name,
        'Address5Id': _address5Id,
        'Address5NamePrefix': _address5NamePrefix,
        'Address5Name': _address5Name,
        'Address4NamePrefix': _address4NamePrefix,
        'Address4Name': _address4Name,
        'Address3Name': _address3Name,
        'WarehouseWeightLimit': _warehouseWeightLimit,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'WarehouseId': serializeParam(
          _warehouseId,
          ParamType.String,
        ),
        'WarehouseName': serializeParam(
          _warehouseName,
          ParamType.String,
        ),
        'Longitude': serializeParam(
          _longitude,
          ParamType.String,
        ),
        'Latitude': serializeParam(
          _latitude,
          ParamType.String,
        ),
        'Address1Id': serializeParam(
          _address1Id,
          ParamType.String,
        ),
        'Info1': serializeParam(
          _info1,
          ParamType.String,
        ),
        'Address7Id': serializeParam(
          _address7Id,
          ParamType.String,
        ),
        'Address7Name': serializeParam(
          _address7Name,
          ParamType.String,
        ),
        'isNew': serializeParam(
          _isNew,
          ParamType.String,
        ),
        'Note': serializeParam(
          _note,
          ParamType.String,
        ),
        'Address6Id': serializeParam(
          _address6Id,
          ParamType.String,
        ),
        'Address6Name': serializeParam(
          _address6Name,
          ParamType.String,
        ),
        'Address5Id': serializeParam(
          _address5Id,
          ParamType.String,
        ),
        'Address5NamePrefix': serializeParam(
          _address5NamePrefix,
          ParamType.String,
        ),
        'Address5Name': serializeParam(
          _address5Name,
          ParamType.String,
        ),
        'Address4NamePrefix': serializeParam(
          _address4NamePrefix,
          ParamType.String,
        ),
        'Address4Name': serializeParam(
          _address4Name,
          ParamType.String,
        ),
        'Address3Name': serializeParam(
          _address3Name,
          ParamType.String,
        ),
        'WarehouseWeightLimit': serializeParam(
          _warehouseWeightLimit,
          ParamType.String,
        ),
      }.withoutNulls;

  static EuropostPointsStruct fromSerializableMap(Map<String, dynamic> data) =>
      EuropostPointsStruct(
        warehouseId: deserializeParam(
          data['WarehouseId'],
          ParamType.String,
          false,
        ),
        warehouseName: deserializeParam(
          data['WarehouseName'],
          ParamType.String,
          false,
        ),
        longitude: deserializeParam(
          data['Longitude'],
          ParamType.String,
          false,
        ),
        latitude: deserializeParam(
          data['Latitude'],
          ParamType.String,
          false,
        ),
        address1Id: deserializeParam(
          data['Address1Id'],
          ParamType.String,
          false,
        ),
        info1: deserializeParam(
          data['Info1'],
          ParamType.String,
          false,
        ),
        address7Id: deserializeParam(
          data['Address7Id'],
          ParamType.String,
          false,
        ),
        address7Name: deserializeParam(
          data['Address7Name'],
          ParamType.String,
          false,
        ),
        isNew: deserializeParam(
          data['isNew'],
          ParamType.String,
          false,
        ),
        note: deserializeParam(
          data['Note'],
          ParamType.String,
          false,
        ),
        address6Id: deserializeParam(
          data['Address6Id'],
          ParamType.String,
          false,
        ),
        address6Name: deserializeParam(
          data['Address6Name'],
          ParamType.String,
          false,
        ),
        address5Id: deserializeParam(
          data['Address5Id'],
          ParamType.String,
          false,
        ),
        address5NamePrefix: deserializeParam(
          data['Address5NamePrefix'],
          ParamType.String,
          false,
        ),
        address5Name: deserializeParam(
          data['Address5Name'],
          ParamType.String,
          false,
        ),
        address4NamePrefix: deserializeParam(
          data['Address4NamePrefix'],
          ParamType.String,
          false,
        ),
        address4Name: deserializeParam(
          data['Address4Name'],
          ParamType.String,
          false,
        ),
        address3Name: deserializeParam(
          data['Address3Name'],
          ParamType.String,
          false,
        ),
        warehouseWeightLimit: deserializeParam(
          data['WarehouseWeightLimit'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'EuropostPointsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EuropostPointsStruct &&
        warehouseId == other.warehouseId &&
        warehouseName == other.warehouseName &&
        longitude == other.longitude &&
        latitude == other.latitude &&
        address1Id == other.address1Id &&
        info1 == other.info1 &&
        address7Id == other.address7Id &&
        address7Name == other.address7Name &&
        isNew == other.isNew &&
        note == other.note &&
        address6Id == other.address6Id &&
        address6Name == other.address6Name &&
        address5Id == other.address5Id &&
        address5NamePrefix == other.address5NamePrefix &&
        address5Name == other.address5Name &&
        address4NamePrefix == other.address4NamePrefix &&
        address4Name == other.address4Name &&
        address3Name == other.address3Name &&
        warehouseWeightLimit == other.warehouseWeightLimit;
  }

  @override
  int get hashCode => const ListEquality().hash([
        warehouseId,
        warehouseName,
        longitude,
        latitude,
        address1Id,
        info1,
        address7Id,
        address7Name,
        isNew,
        note,
        address6Id,
        address6Name,
        address5Id,
        address5NamePrefix,
        address5Name,
        address4NamePrefix,
        address4Name,
        address3Name,
        warehouseWeightLimit
      ]);
}

EuropostPointsStruct createEuropostPointsStruct({
  String? warehouseId,
  String? warehouseName,
  String? longitude,
  String? latitude,
  String? address1Id,
  String? info1,
  String? address7Id,
  String? address7Name,
  String? isNew,
  String? note,
  String? address6Id,
  String? address6Name,
  String? address5Id,
  String? address5NamePrefix,
  String? address5Name,
  String? address4NamePrefix,
  String? address4Name,
  String? address3Name,
  String? warehouseWeightLimit,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    EuropostPointsStruct(
      warehouseId: warehouseId,
      warehouseName: warehouseName,
      longitude: longitude,
      latitude: latitude,
      address1Id: address1Id,
      info1: info1,
      address7Id: address7Id,
      address7Name: address7Name,
      isNew: isNew,
      note: note,
      address6Id: address6Id,
      address6Name: address6Name,
      address5Id: address5Id,
      address5NamePrefix: address5NamePrefix,
      address5Name: address5Name,
      address4NamePrefix: address4NamePrefix,
      address4Name: address4Name,
      address3Name: address3Name,
      warehouseWeightLimit: warehouseWeightLimit,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

EuropostPointsStruct? updateEuropostPointsStruct(
  EuropostPointsStruct? europostPoints, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    europostPoints
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addEuropostPointsStructData(
  Map<String, dynamic> firestoreData,
  EuropostPointsStruct? europostPoints,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (europostPoints == null) {
    return;
  }
  if (europostPoints.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && europostPoints.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final europostPointsData =
      getEuropostPointsFirestoreData(europostPoints, forFieldValue);
  final nestedData =
      europostPointsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = europostPoints.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getEuropostPointsFirestoreData(
  EuropostPointsStruct? europostPoints, [
  bool forFieldValue = false,
]) {
  if (europostPoints == null) {
    return {};
  }
  final firestoreData = mapToFirestore(europostPoints.toMap());

  // Add any Firestore field values
  mapToFirestore(europostPoints.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getEuropostPointsListFirestoreData(
  List<EuropostPointsStruct>? europostPointss,
) =>
    europostPointss
        ?.map((e) => getEuropostPointsFirestoreData(e, true))
        .toList() ??
    [];

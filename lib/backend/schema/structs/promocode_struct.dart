// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class PromocodeStruct extends FFFirebaseStruct {
  PromocodeStruct({
    int? id,
    String? name,
    int? discount,
    String? code,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _name = name,
        _discount = discount,
        _code = code,
        super(firestoreUtilData);

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "discount" field.
  int? _discount;
  int get discount => _discount ?? 0;
  set discount(int? val) => _discount = val;

  void incrementDiscount(int amount) => discount = discount + amount;

  bool hasDiscount() => _discount != null;

  // "code" field.
  String? _code;
  String get code => _code ?? '';
  set code(String? val) => _code = val;

  bool hasCode() => _code != null;

  static PromocodeStruct fromMap(Map<String, dynamic> data) => PromocodeStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        discount: castToType<int>(data['discount']),
        code: data['code'] as String?,
      );

  static PromocodeStruct? maybeFromMap(dynamic data) => data is Map
      ? PromocodeStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'discount': _discount,
        'code': _code,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'discount': serializeParam(
          _discount,
          ParamType.int,
        ),
        'code': serializeParam(
          _code,
          ParamType.String,
        ),
      }.withoutNulls;

  static PromocodeStruct fromSerializableMap(Map<String, dynamic> data) =>
      PromocodeStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        discount: deserializeParam(
          data['discount'],
          ParamType.int,
          false,
        ),
        code: deserializeParam(
          data['code'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PromocodeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PromocodeStruct &&
        id == other.id &&
        name == other.name &&
        discount == other.discount &&
        code == other.code;
  }

  @override
  int get hashCode => const ListEquality().hash([id, name, discount, code]);
}

PromocodeStruct createPromocodeStruct({
  int? id,
  String? name,
  int? discount,
  String? code,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PromocodeStruct(
      id: id,
      name: name,
      discount: discount,
      code: code,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PromocodeStruct? updatePromocodeStruct(
  PromocodeStruct? promocode, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    promocode
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPromocodeStructData(
  Map<String, dynamic> firestoreData,
  PromocodeStruct? promocode,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (promocode == null) {
    return;
  }
  if (promocode.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && promocode.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final promocodeData = getPromocodeFirestoreData(promocode, forFieldValue);
  final nestedData = promocodeData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = promocode.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPromocodeFirestoreData(
  PromocodeStruct? promocode, [
  bool forFieldValue = false,
]) {
  if (promocode == null) {
    return {};
  }
  final firestoreData = mapToFirestore(promocode.toMap());

  // Add any Firestore field values
  mapToFirestore(promocode.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPromocodeListFirestoreData(
  List<PromocodeStruct>? promocodes,
) =>
    promocodes?.map((e) => getPromocodeFirestoreData(e, true)).toList() ?? [];

// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class RecipientStruct extends FFFirebaseStruct {
  RecipientStruct({
    int? id,
    String? fullName,
    String? name,
    String? lastname,
    String? surname,
    String? phone,
    String? email,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _fullName = fullName,
        _name = name,
        _lastname = lastname,
        _surname = surname,
        _phone = phone,
        _email = email,
        super(firestoreUtilData);

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "full_name" field.
  String? _fullName;
  String get fullName => _fullName ?? '';
  set fullName(String? val) => _fullName = val;

  bool hasFullName() => _fullName != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "lastname" field.
  String? _lastname;
  String get lastname => _lastname ?? '';
  set lastname(String? val) => _lastname = val;

  bool hasLastname() => _lastname != null;

  // "surname" field.
  String? _surname;
  String get surname => _surname ?? '';
  set surname(String? val) => _surname = val;

  bool hasSurname() => _surname != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  set phone(String? val) => _phone = val;

  bool hasPhone() => _phone != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  static RecipientStruct fromMap(Map<String, dynamic> data) => RecipientStruct(
        id: castToType<int>(data['id']),
        fullName: data['full_name'] as String?,
        name: data['name'] as String?,
        lastname: data['lastname'] as String?,
        surname: data['surname'] as String?,
        phone: data['phone'] as String?,
        email: data['email'] as String?,
      );

  static RecipientStruct? maybeFromMap(dynamic data) => data is Map
      ? RecipientStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'full_name': _fullName,
        'name': _name,
        'lastname': _lastname,
        'surname': _surname,
        'phone': _phone,
        'email': _email,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'full_name': serializeParam(
          _fullName,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'lastname': serializeParam(
          _lastname,
          ParamType.String,
        ),
        'surname': serializeParam(
          _surname,
          ParamType.String,
        ),
        'phone': serializeParam(
          _phone,
          ParamType.String,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
      }.withoutNulls;

  static RecipientStruct fromSerializableMap(Map<String, dynamic> data) =>
      RecipientStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        fullName: deserializeParam(
          data['full_name'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        lastname: deserializeParam(
          data['lastname'],
          ParamType.String,
          false,
        ),
        surname: deserializeParam(
          data['surname'],
          ParamType.String,
          false,
        ),
        phone: deserializeParam(
          data['phone'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'RecipientStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RecipientStruct &&
        id == other.id &&
        fullName == other.fullName &&
        name == other.name &&
        lastname == other.lastname &&
        surname == other.surname &&
        phone == other.phone &&
        email == other.email;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, fullName, name, lastname, surname, phone, email]);
}

RecipientStruct createRecipientStruct({
  int? id,
  String? fullName,
  String? name,
  String? lastname,
  String? surname,
  String? phone,
  String? email,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    RecipientStruct(
      id: id,
      fullName: fullName,
      name: name,
      lastname: lastname,
      surname: surname,
      phone: phone,
      email: email,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

RecipientStruct? updateRecipientStruct(
  RecipientStruct? recipient, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    recipient
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addRecipientStructData(
  Map<String, dynamic> firestoreData,
  RecipientStruct? recipient,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (recipient == null) {
    return;
  }
  if (recipient.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && recipient.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final recipientData = getRecipientFirestoreData(recipient, forFieldValue);
  final nestedData = recipientData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = recipient.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getRecipientFirestoreData(
  RecipientStruct? recipient, [
  bool forFieldValue = false,
]) {
  if (recipient == null) {
    return {};
  }
  final firestoreData = mapToFirestore(recipient.toMap());

  // Add any Firestore field values
  mapToFirestore(recipient.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getRecipientListFirestoreData(
  List<RecipientStruct>? recipients,
) =>
    recipients?.map((e) => getRecipientFirestoreData(e, true)).toList() ?? [];

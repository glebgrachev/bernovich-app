import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FailedLoginsRecord extends FirestoreRecord {
  FailedLoginsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "attempts" field.
  int? _attempts;
  int get attempts => _attempts ?? 0;
  bool hasAttempts() => _attempts != null;

  // "lastAttemptAt" field.
  DateTime? _lastAttemptAt;
  DateTime? get lastAttemptAt => _lastAttemptAt;
  bool hasLastAttemptAt() => _lastAttemptAt != null;

  // "lockedUntil" field.
  DateTime? _lockedUntil;
  DateTime? get lockedUntil => _lockedUntil;
  bool hasLockedUntil() => _lockedUntil != null;

  // "maxAttempts" field.
  int? _maxAttempts;
  int get maxAttempts => _maxAttempts ?? 0;
  bool hasMaxAttempts() => _maxAttempts != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _attempts = castToType<int>(snapshotData['attempts']);
    _lastAttemptAt = snapshotData['lastAttemptAt'] as DateTime?;
    _lockedUntil = snapshotData['lockedUntil'] as DateTime?;
    _maxAttempts = castToType<int>(snapshotData['maxAttempts']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('failed_logins');

  static Stream<FailedLoginsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FailedLoginsRecord.fromSnapshot(s));

  static Future<FailedLoginsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FailedLoginsRecord.fromSnapshot(s));

  static FailedLoginsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FailedLoginsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FailedLoginsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FailedLoginsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FailedLoginsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FailedLoginsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createFailedLoginsRecordData({
  String? email,
  int? attempts,
  DateTime? lastAttemptAt,
  DateTime? lockedUntil,
  int? maxAttempts,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'attempts': attempts,
      'lastAttemptAt': lastAttemptAt,
      'lockedUntil': lockedUntil,
      'maxAttempts': maxAttempts,
    }.withoutNulls,
  );

  return firestoreData;
}

class FailedLoginsRecordDocumentEquality
    implements Equality<FailedLoginsRecord> {
  const FailedLoginsRecordDocumentEquality();

  @override
  bool equals(FailedLoginsRecord? e1, FailedLoginsRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.attempts == e2?.attempts &&
        e1?.lastAttemptAt == e2?.lastAttemptAt &&
        e1?.lockedUntil == e2?.lockedUntil &&
        e1?.maxAttempts == e2?.maxAttempts;
  }

  @override
  int hash(FailedLoginsRecord? e) => const ListEquality().hash([
        e?.email,
        e?.attempts,
        e?.lastAttemptAt,
        e?.lockedUntil,
        e?.maxAttempts
      ]);

  @override
  bool isValidKey(Object? o) => o is FailedLoginsRecord;
}

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OperadoresRecord extends FirestoreRecord {
  OperadoresRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('operadores');

  static Stream<OperadoresRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OperadoresRecord.fromSnapshot(s));

  static Future<OperadoresRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => OperadoresRecord.fromSnapshot(s));

  static OperadoresRecord fromSnapshot(DocumentSnapshot snapshot) =>
      OperadoresRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OperadoresRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OperadoresRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OperadoresRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OperadoresRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createOperadoresRecordData({
  String? nombre,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
    }.withoutNulls,
  );

  return firestoreData;
}

class OperadoresRecordDocumentEquality implements Equality<OperadoresRecord> {
  const OperadoresRecordDocumentEquality();

  @override
  bool equals(OperadoresRecord? e1, OperadoresRecord? e2) {
    return e1?.nombre == e2?.nombre;
  }

  @override
  int hash(OperadoresRecord? e) => const ListEquality().hash([e?.nombre]);

  @override
  bool isValidKey(Object? o) => o is OperadoresRecord;
}

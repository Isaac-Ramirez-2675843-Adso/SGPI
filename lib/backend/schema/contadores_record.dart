import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ContadoresRecord extends FirestoreRecord {
  ContadoresRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "entrada" field.
  int? _entrada;
  int get entrada => _entrada ?? 0;
  bool hasEntrada() => _entrada != null;

  // "salida" field.
  int? _salida;
  int get salida => _salida ?? 0;
  bool hasSalida() => _salida != null;

  void _initializeFields() {
    _entrada = castToType<int>(snapshotData['entrada']);
    _salida = castToType<int>(snapshotData['salida']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('contadores');

  static Stream<ContadoresRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ContadoresRecord.fromSnapshot(s));

  static Future<ContadoresRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ContadoresRecord.fromSnapshot(s));

  static ContadoresRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ContadoresRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ContadoresRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ContadoresRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ContadoresRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ContadoresRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createContadoresRecordData({
  int? entrada,
  int? salida,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'entrada': entrada,
      'salida': salida,
    }.withoutNulls,
  );

  return firestoreData;
}

class ContadoresRecordDocumentEquality implements Equality<ContadoresRecord> {
  const ContadoresRecordDocumentEquality();

  @override
  bool equals(ContadoresRecord? e1, ContadoresRecord? e2) {
    return e1?.entrada == e2?.entrada && e1?.salida == e2?.salida;
  }

  @override
  int hash(ContadoresRecord? e) =>
      const ListEquality().hash([e?.entrada, e?.salida]);

  @override
  bool isValidKey(Object? o) => o is ContadoresRecord;
}

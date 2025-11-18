import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IngresoMotosClientesRecord extends FirestoreRecord {
  IngresoMotosClientesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "placa" field.
  String? _placa;
  String get placa => _placa ?? '';
  bool hasPlaca() => _placa != null;

  // "posicion" field.
  int? _posicion;
  int get posicion => _posicion ?? 0;
  bool hasPosicion() => _posicion != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  void _initializeFields() {
    _placa = snapshotData['placa'] as String?;
    _posicion = castToType<int>(snapshotData['posicion']);
    _fecha = snapshotData['fecha'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('ingresoMotosClientes');

  static Stream<IngresoMotosClientesRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => IngresoMotosClientesRecord.fromSnapshot(s));

  static Future<IngresoMotosClientesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => IngresoMotosClientesRecord.fromSnapshot(s));

  static IngresoMotosClientesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      IngresoMotosClientesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IngresoMotosClientesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IngresoMotosClientesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IngresoMotosClientesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IngresoMotosClientesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createIngresoMotosClientesRecordData({
  String? placa,
  int? posicion,
  DateTime? fecha,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'placa': placa,
      'posicion': posicion,
      'fecha': fecha,
    }.withoutNulls,
  );

  return firestoreData;
}

class IngresoMotosClientesRecordDocumentEquality
    implements Equality<IngresoMotosClientesRecord> {
  const IngresoMotosClientesRecordDocumentEquality();

  @override
  bool equals(IngresoMotosClientesRecord? e1, IngresoMotosClientesRecord? e2) {
    return e1?.placa == e2?.placa &&
        e1?.posicion == e2?.posicion &&
        e1?.fecha == e2?.fecha;
  }

  @override
  int hash(IngresoMotosClientesRecord? e) =>
      const ListEquality().hash([e?.placa, e?.posicion, e?.fecha]);

  @override
  bool isValidKey(Object? o) => o is IngresoMotosClientesRecord;
}

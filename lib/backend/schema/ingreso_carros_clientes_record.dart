import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IngresoCarrosClientesRecord extends FirestoreRecord {
  IngresoCarrosClientesRecord._(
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
      FirebaseFirestore.instance.collection('ingresoCarrosClientes');

  static Stream<IngresoCarrosClientesRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => IngresoCarrosClientesRecord.fromSnapshot(s));

  static Future<IngresoCarrosClientesRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => IngresoCarrosClientesRecord.fromSnapshot(s));

  static IngresoCarrosClientesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      IngresoCarrosClientesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IngresoCarrosClientesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IngresoCarrosClientesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IngresoCarrosClientesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IngresoCarrosClientesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createIngresoCarrosClientesRecordData({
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

class IngresoCarrosClientesRecordDocumentEquality
    implements Equality<IngresoCarrosClientesRecord> {
  const IngresoCarrosClientesRecordDocumentEquality();

  @override
  bool equals(
      IngresoCarrosClientesRecord? e1, IngresoCarrosClientesRecord? e2) {
    return e1?.placa == e2?.placa &&
        e1?.posicion == e2?.posicion &&
        e1?.fecha == e2?.fecha;
  }

  @override
  int hash(IngresoCarrosClientesRecord? e) =>
      const ListEquality().hash([e?.placa, e?.posicion, e?.fecha]);

  @override
  bool isValidKey(Object? o) => o is IngresoCarrosClientesRecord;
}

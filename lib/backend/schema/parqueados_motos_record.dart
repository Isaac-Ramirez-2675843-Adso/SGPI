import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ParqueadosMotosRecord extends FirestoreRecord {
  ParqueadosMotosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "numeroEntrada" field.
  String? _numeroEntrada;
  String get numeroEntrada => _numeroEntrada ?? '';
  bool hasNumeroEntrada() => _numeroEntrada != null;

  // "placa" field.
  String? _placa;
  String get placa => _placa ?? '';
  bool hasPlaca() => _placa != null;

  // "horaEntrada" field.
  String? _horaEntrada;
  String get horaEntrada => _horaEntrada ?? '';
  bool hasHoraEntrada() => _horaEntrada != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  // "operador" field.
  String? _operador;
  String get operador => _operador ?? '';
  bool hasOperador() => _operador != null;

  // "posicion" field.
  int? _posicion;
  int get posicion => _posicion ?? 0;
  bool hasPosicion() => _posicion != null;

  void _initializeFields() {
    _numeroEntrada = snapshotData['numeroEntrada'] as String?;
    _placa = snapshotData['placa'] as String?;
    _horaEntrada = snapshotData['horaEntrada'] as String?;
    _tipo = snapshotData['tipo'] as String?;
    _operador = snapshotData['operador'] as String?;
    _posicion = castToType<int>(snapshotData['posicion']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('parqueadosMotos');

  static Stream<ParqueadosMotosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ParqueadosMotosRecord.fromSnapshot(s));

  static Future<ParqueadosMotosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ParqueadosMotosRecord.fromSnapshot(s));

  static ParqueadosMotosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ParqueadosMotosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ParqueadosMotosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ParqueadosMotosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ParqueadosMotosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ParqueadosMotosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createParqueadosMotosRecordData({
  String? numeroEntrada,
  String? placa,
  String? horaEntrada,
  String? tipo,
  String? operador,
  int? posicion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'numeroEntrada': numeroEntrada,
      'placa': placa,
      'horaEntrada': horaEntrada,
      'tipo': tipo,
      'operador': operador,
      'posicion': posicion,
    }.withoutNulls,
  );

  return firestoreData;
}

class ParqueadosMotosRecordDocumentEquality
    implements Equality<ParqueadosMotosRecord> {
  const ParqueadosMotosRecordDocumentEquality();

  @override
  bool equals(ParqueadosMotosRecord? e1, ParqueadosMotosRecord? e2) {
    return e1?.numeroEntrada == e2?.numeroEntrada &&
        e1?.placa == e2?.placa &&
        e1?.horaEntrada == e2?.horaEntrada &&
        e1?.tipo == e2?.tipo &&
        e1?.operador == e2?.operador &&
        e1?.posicion == e2?.posicion;
  }

  @override
  int hash(ParqueadosMotosRecord? e) => const ListEquality().hash([
        e?.numeroEntrada,
        e?.placa,
        e?.horaEntrada,
        e?.tipo,
        e?.operador,
        e?.posicion
      ]);

  @override
  bool isValidKey(Object? o) => o is ParqueadosMotosRecord;
}

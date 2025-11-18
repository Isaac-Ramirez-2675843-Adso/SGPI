import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RegistrosHistorialRecord extends FirestoreRecord {
  RegistrosHistorialRecord._(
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

  // "numeroSalida" field.
  String? _numeroSalida;
  String get numeroSalida => _numeroSalida ?? '';
  bool hasNumeroSalida() => _numeroSalida != null;

  // "horaSalida" field.
  String? _horaSalida;
  String get horaSalida => _horaSalida ?? '';
  bool hasHoraSalida() => _horaSalida != null;

  // "subTotal" field.
  double? _subTotal;
  double get subTotal => _subTotal ?? 0.0;
  bool hasSubTotal() => _subTotal != null;

  // "iva" field.
  double? _iva;
  double get iva => _iva ?? 0.0;
  bool hasIva() => _iva != null;

  // "total" field.
  double? _total;
  double get total => _total ?? 0.0;
  bool hasTotal() => _total != null;

  // "posicion" field.
  int? _posicion;
  int get posicion => _posicion ?? 0;
  bool hasPosicion() => _posicion != null;

  // "fecha" field.
  String? _fecha;
  String get fecha => _fecha ?? '';
  bool hasFecha() => _fecha != null;

  void _initializeFields() {
    _numeroEntrada = snapshotData['numeroEntrada'] as String?;
    _placa = snapshotData['placa'] as String?;
    _horaEntrada = snapshotData['horaEntrada'] as String?;
    _tipo = snapshotData['tipo'] as String?;
    _operador = snapshotData['operador'] as String?;
    _numeroSalida = snapshotData['numeroSalida'] as String?;
    _horaSalida = snapshotData['horaSalida'] as String?;
    _subTotal = castToType<double>(snapshotData['subTotal']);
    _iva = castToType<double>(snapshotData['iva']);
    _total = castToType<double>(snapshotData['total']);
    _posicion = castToType<int>(snapshotData['posicion']);
    _fecha = snapshotData['fecha'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('registrosHistorial');

  static Stream<RegistrosHistorialRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RegistrosHistorialRecord.fromSnapshot(s));

  static Future<RegistrosHistorialRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => RegistrosHistorialRecord.fromSnapshot(s));

  static RegistrosHistorialRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RegistrosHistorialRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RegistrosHistorialRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RegistrosHistorialRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RegistrosHistorialRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RegistrosHistorialRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRegistrosHistorialRecordData({
  String? numeroEntrada,
  String? placa,
  String? horaEntrada,
  String? tipo,
  String? operador,
  String? numeroSalida,
  String? horaSalida,
  double? subTotal,
  double? iva,
  double? total,
  int? posicion,
  String? fecha,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'numeroEntrada': numeroEntrada,
      'placa': placa,
      'horaEntrada': horaEntrada,
      'tipo': tipo,
      'operador': operador,
      'numeroSalida': numeroSalida,
      'horaSalida': horaSalida,
      'subTotal': subTotal,
      'iva': iva,
      'total': total,
      'posicion': posicion,
      'fecha': fecha,
    }.withoutNulls,
  );

  return firestoreData;
}

class RegistrosHistorialRecordDocumentEquality
    implements Equality<RegistrosHistorialRecord> {
  const RegistrosHistorialRecordDocumentEquality();

  @override
  bool equals(RegistrosHistorialRecord? e1, RegistrosHistorialRecord? e2) {
    return e1?.numeroEntrada == e2?.numeroEntrada &&
        e1?.placa == e2?.placa &&
        e1?.horaEntrada == e2?.horaEntrada &&
        e1?.tipo == e2?.tipo &&
        e1?.operador == e2?.operador &&
        e1?.numeroSalida == e2?.numeroSalida &&
        e1?.horaSalida == e2?.horaSalida &&
        e1?.subTotal == e2?.subTotal &&
        e1?.iva == e2?.iva &&
        e1?.total == e2?.total &&
        e1?.posicion == e2?.posicion &&
        e1?.fecha == e2?.fecha;
  }

  @override
  int hash(RegistrosHistorialRecord? e) => const ListEquality().hash([
        e?.numeroEntrada,
        e?.placa,
        e?.horaEntrada,
        e?.tipo,
        e?.operador,
        e?.numeroSalida,
        e?.horaSalida,
        e?.subTotal,
        e?.iva,
        e?.total,
        e?.posicion,
        e?.fecha
      ]);

  @override
  bool isValidKey(Object? o) => o is RegistrosHistorialRecord;
}

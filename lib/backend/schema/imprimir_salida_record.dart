import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ImprimirSalidaRecord extends FirestoreRecord {
  ImprimirSalidaRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "numeroSalida" field.
  String? _numeroSalida;
  String get numeroSalida => _numeroSalida ?? '';
  bool hasNumeroSalida() => _numeroSalida != null;

  // "fecha" field.
  String? _fecha;
  String get fecha => _fecha ?? '';
  bool hasFecha() => _fecha != null;

  // "placa" field.
  String? _placa;
  String get placa => _placa ?? '';
  bool hasPlaca() => _placa != null;

  // "horaEntrada" field.
  String? _horaEntrada;
  String get horaEntrada => _horaEntrada ?? '';
  bool hasHoraEntrada() => _horaEntrada != null;

  // "horaSalida" field.
  String? _horaSalida;
  String get horaSalida => _horaSalida ?? '';
  bool hasHoraSalida() => _horaSalida != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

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

  void _initializeFields() {
    _numeroSalida = snapshotData['numeroSalida'] as String?;
    _fecha = snapshotData['fecha'] as String?;
    _placa = snapshotData['placa'] as String?;
    _horaEntrada = snapshotData['horaEntrada'] as String?;
    _horaSalida = snapshotData['horaSalida'] as String?;
    _tipo = snapshotData['tipo'] as String?;
    _subTotal = castToType<double>(snapshotData['subTotal']);
    _iva = castToType<double>(snapshotData['iva']);
    _total = castToType<double>(snapshotData['total']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('imprimirSalida');

  static Stream<ImprimirSalidaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ImprimirSalidaRecord.fromSnapshot(s));

  static Future<ImprimirSalidaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ImprimirSalidaRecord.fromSnapshot(s));

  static ImprimirSalidaRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ImprimirSalidaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ImprimirSalidaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ImprimirSalidaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ImprimirSalidaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ImprimirSalidaRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createImprimirSalidaRecordData({
  String? numeroSalida,
  String? fecha,
  String? placa,
  String? horaEntrada,
  String? horaSalida,
  String? tipo,
  double? subTotal,
  double? iva,
  double? total,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'numeroSalida': numeroSalida,
      'fecha': fecha,
      'placa': placa,
      'horaEntrada': horaEntrada,
      'horaSalida': horaSalida,
      'tipo': tipo,
      'subTotal': subTotal,
      'iva': iva,
      'total': total,
    }.withoutNulls,
  );

  return firestoreData;
}

class ImprimirSalidaRecordDocumentEquality
    implements Equality<ImprimirSalidaRecord> {
  const ImprimirSalidaRecordDocumentEquality();

  @override
  bool equals(ImprimirSalidaRecord? e1, ImprimirSalidaRecord? e2) {
    return e1?.numeroSalida == e2?.numeroSalida &&
        e1?.fecha == e2?.fecha &&
        e1?.placa == e2?.placa &&
        e1?.horaEntrada == e2?.horaEntrada &&
        e1?.horaSalida == e2?.horaSalida &&
        e1?.tipo == e2?.tipo &&
        e1?.subTotal == e2?.subTotal &&
        e1?.iva == e2?.iva &&
        e1?.total == e2?.total;
  }

  @override
  int hash(ImprimirSalidaRecord? e) => const ListEquality().hash([
        e?.numeroSalida,
        e?.fecha,
        e?.placa,
        e?.horaEntrada,
        e?.horaSalida,
        e?.tipo,
        e?.subTotal,
        e?.iva,
        e?.total
      ]);

  @override
  bool isValidKey(Object? o) => o is ImprimirSalidaRecord;
}

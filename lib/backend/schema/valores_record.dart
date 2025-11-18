import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ValoresRecord extends FirestoreRecord {
  ValoresRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "horaCarro" field.
  double? _horaCarro;
  double get horaCarro => _horaCarro ?? 0.0;
  bool hasHoraCarro() => _horaCarro != null;

  // "horaMoto" field.
  double? _horaMoto;
  double get horaMoto => _horaMoto ?? 0.0;
  bool hasHoraMoto() => _horaMoto != null;

  // "Fraccion" field.
  double? _fraccion;
  double get fraccion => _fraccion ?? 0.0;
  bool hasFraccion() => _fraccion != null;

  // "iva" field.
  double? _iva;
  double get iva => _iva ?? 0.0;
  bool hasIva() => _iva != null;

  // "tiempoReserva" field.
  int? _tiempoReserva;
  int get tiempoReserva => _tiempoReserva ?? 0;
  bool hasTiempoReserva() => _tiempoReserva != null;

  void _initializeFields() {
    _horaCarro = castToType<double>(snapshotData['horaCarro']);
    _horaMoto = castToType<double>(snapshotData['horaMoto']);
    _fraccion = castToType<double>(snapshotData['Fraccion']);
    _iva = castToType<double>(snapshotData['iva']);
    _tiempoReserva = castToType<int>(snapshotData['tiempoReserva']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('valores');

  static Stream<ValoresRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ValoresRecord.fromSnapshot(s));

  static Future<ValoresRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ValoresRecord.fromSnapshot(s));

  static ValoresRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ValoresRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ValoresRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ValoresRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ValoresRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ValoresRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createValoresRecordData({
  double? horaCarro,
  double? horaMoto,
  double? fraccion,
  double? iva,
  int? tiempoReserva,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'horaCarro': horaCarro,
      'horaMoto': horaMoto,
      'Fraccion': fraccion,
      'iva': iva,
      'tiempoReserva': tiempoReserva,
    }.withoutNulls,
  );

  return firestoreData;
}

class ValoresRecordDocumentEquality implements Equality<ValoresRecord> {
  const ValoresRecordDocumentEquality();

  @override
  bool equals(ValoresRecord? e1, ValoresRecord? e2) {
    return e1?.horaCarro == e2?.horaCarro &&
        e1?.horaMoto == e2?.horaMoto &&
        e1?.fraccion == e2?.fraccion &&
        e1?.iva == e2?.iva &&
        e1?.tiempoReserva == e2?.tiempoReserva;
  }

  @override
  int hash(ValoresRecord? e) => const ListEquality()
      .hash([e?.horaCarro, e?.horaMoto, e?.fraccion, e?.iva, e?.tiempoReserva]);

  @override
  bool isValidKey(Object? o) => o is ValoresRecord;
}

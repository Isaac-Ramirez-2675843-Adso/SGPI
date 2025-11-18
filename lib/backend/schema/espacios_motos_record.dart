import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EspaciosMotosRecord extends FirestoreRecord {
  EspaciosMotosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "posicion" field.
  int? _posicion;
  int get posicion => _posicion ?? 0;
  bool hasPosicion() => _posicion != null;

  // "opcion" field.
  bool? _opcion;
  bool get opcion => _opcion ?? false;
  bool hasOpcion() => _opcion != null;

  // "condicion" field.
  String? _condicion;
  String get condicion => _condicion ?? '';
  bool hasCondicion() => _condicion != null;

  // "placa" field.
  String? _placa;
  String get placa => _placa ?? '';
  bool hasPlaca() => _placa != null;

  // "hora" field.
  String? _hora;
  String get hora => _hora ?? '';
  bool hasHora() => _hora != null;

  void _initializeFields() {
    _posicion = castToType<int>(snapshotData['posicion']);
    _opcion = snapshotData['opcion'] as bool?;
    _condicion = snapshotData['condicion'] as String?;
    _placa = snapshotData['placa'] as String?;
    _hora = snapshotData['hora'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('espaciosMotos');

  static Stream<EspaciosMotosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EspaciosMotosRecord.fromSnapshot(s));

  static Future<EspaciosMotosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EspaciosMotosRecord.fromSnapshot(s));

  static EspaciosMotosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EspaciosMotosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EspaciosMotosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EspaciosMotosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EspaciosMotosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EspaciosMotosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEspaciosMotosRecordData({
  int? posicion,
  bool? opcion,
  String? condicion,
  String? placa,
  String? hora,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'posicion': posicion,
      'opcion': opcion,
      'condicion': condicion,
      'placa': placa,
      'hora': hora,
    }.withoutNulls,
  );

  return firestoreData;
}

class EspaciosMotosRecordDocumentEquality
    implements Equality<EspaciosMotosRecord> {
  const EspaciosMotosRecordDocumentEquality();

  @override
  bool equals(EspaciosMotosRecord? e1, EspaciosMotosRecord? e2) {
    return e1?.posicion == e2?.posicion &&
        e1?.opcion == e2?.opcion &&
        e1?.condicion == e2?.condicion &&
        e1?.placa == e2?.placa &&
        e1?.hora == e2?.hora;
  }

  @override
  int hash(EspaciosMotosRecord? e) => const ListEquality()
      .hash([e?.posicion, e?.opcion, e?.condicion, e?.placa, e?.hora]);

  @override
  bool isValidKey(Object? o) => o is EspaciosMotosRecord;
}

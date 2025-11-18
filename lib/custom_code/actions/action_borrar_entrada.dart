// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<void> actionBorrarEntrada() async {
  final collectionRef =
      FirebaseFirestore.instance.collection('imprimirEntrada');

  try {
    final querySnapshot = await collectionRef.get();
    for (var doc in querySnapshot.docs) {
      await doc.reference.delete();
    }
    print('Todos los documentos en "trabajos" han sido eliminados.');
  } catch (e) {
    print('Error al eliminar documentos: $e');
  }
}

// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> borrarEspaciosCarros() async {
  try {
    final firestore = FirebaseFirestore.instance;

    // Obtener todos los documentos de la colección 'espaciosCarros'
    final snapshot = await firestore.collection('espaciosCarros').get();

    // Eliminar cada documento de la colección
    for (final doc in snapshot.docs) {
      await doc.reference.delete();
    }

    print(
        '✅ Colección "espaciosCarros" borrada con éxito (${snapshot.docs.length} documentos).');
  } catch (e) {
    print('❌ Error al borrar la colección espaciosCarros: $e');
    throw Exception('Error al borrar la colección espaciosCarros: $e');
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> actualizarEspacioPorPosicionCarros(String posicion) async {
  final firestore = FirebaseFirestore.instance;

  try {
    // Buscar el documento con la posición indicada
    final querySnapshot = await firestore
        .collection('espaciosCarros')
        .where('posicion', isEqualTo: posicion)
        .limit(1) // Solo uno, si es único
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      final doc = querySnapshot.docs.first;

      // Actualizar los campos deseados
      await firestore.collection('espaciosCarros').doc(doc.id).update({
        'placa': '',
        'condicion': 'Libre',
        'hora': '',
        'opcion': false,
      });

      print('✅ Espacio en posición $posicion actualizado correctamente.');
    } else {
      print('⚠️ No se encontró ningún espacio con la posición $posicion.');
    }
  } catch (e) {
    print('❌ Error al actualizar el espacio: $e');
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

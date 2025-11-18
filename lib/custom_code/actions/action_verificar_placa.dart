// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<bool> actionVerificarPlaca(String placa) async {
  try {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('parqueados')
        .where('placa', isEqualTo: placa)
        .limit(1)
        .get();

    return querySnapshot.docs.isNotEmpty;
  } catch (e) {
    print('Error al verificar la placa: $e');
    return false; // Si falla, se asume que no existe
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
//
// Cuando llames la custom action crea una variable, despues en una condicional
// le colocas un mensaje y en true termina la acccion.

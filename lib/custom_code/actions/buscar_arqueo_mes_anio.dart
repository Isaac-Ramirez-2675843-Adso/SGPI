// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<List<dynamic>> buscarArqueoMesAnio(int mes, int anio) async {
  try {
    final collection = FirebaseFirestore.instance.collection('arqueo');
    final querySnapshot = await collection.get();

    // Filtrar por mes y año (campo fecha string tipo "2025-10-19")
    final resultados = querySnapshot.docs
        .map((doc) => doc.data() as Map<String, dynamic>)
        .where((data) {
      final fecha = data['fecha'] ?? '';
      return fecha.startsWith('$anio-${mes.toString().padLeft(2, '0')}');
    }).toList();

    return List<dynamic>.from(resultados);
  } catch (e) {
    print('Error al buscar arqueo: $e');
    return [];
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

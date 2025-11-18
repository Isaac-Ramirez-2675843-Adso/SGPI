// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

/// En FlutterFlow: definir la Custom Action con 2 inputs:
/// - mes (int)
/// - anio (int)
/// Y configurar la salida como: List of JSON Objects

Future<List<dynamic>> buscarArqueoPorMesAnio(
  int mes,
  int anio,
) async {
  try {
    final collection = FirebaseFirestore.instance.collection('arqueo');

    // Traer todos (si la colección es grande considera añadir paginación o un campo adicional de filtro).
    final querySnapshot = await collection.get();

    // Filtrar localmente y crear lista concreta
    final List<Map<String, dynamic>> encontrados = [];

    for (final doc in querySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>;

      final fechaStr = (data['fecha'] ?? '').toString().trim();
      if (fechaStr.isEmpty) continue;

      DateTime? fecha;

      // Intentar ISO "yyyy-MM-dd" u "yyyy-MM-ddTHH:mm:ss"
      try {
        fecha = DateTime.parse(fechaStr);
      } catch (_) {
        // Intentar "dd/MM/yyyy"
        try {
          final partes = fechaStr.split('/');
          if (partes.length == 3) {
            final dia = int.parse(partes[0]);
            final mesF = int.parse(partes[1]);
            final anioF = int.parse(partes[2]);
            fecha = DateTime(anioF, mesF, dia);
          }
        } catch (_) {
          fecha = null;
        }
      }

      if (fecha == null) continue;

      if (fecha.year == anio && fecha.month == mes) {
        // Añadir campo adicional con el id del doc si lo necesitas
        final item = Map<String, dynamic>.from(data);
        item['__docId'] = doc.id;
        encontrados.add(item);
      }
    }

    // Retornar como List<dynamic> para que FlutterFlow lo acepte
    return encontrados;
  } catch (e) {
    print('Error buscarArqueoPorMesAnio: $e');
    return [];
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

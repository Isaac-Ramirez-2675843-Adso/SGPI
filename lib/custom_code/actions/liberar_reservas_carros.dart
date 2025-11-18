// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

Future<void> liberarReservasCarros() async {
  final firestore = FirebaseFirestore.instance;
  final ahora = DateTime.now();

  try {
    // 1️⃣ Obtener el valor de tiempoReserva desde la colección "valores"
    final valoresSnap = await firestore.collection('valores').limit(1).get();
    if (valoresSnap.docs.isEmpty) return;

    final tiempoReserva = valoresSnap.docs.first.data()['tiempoReserva'];
    if (tiempoReserva == null) return;

    // 2️⃣ Obtener todos los documentos de "espaciosCarros"
    final query = await firestore.collection('espaciosCarros').get();

    for (var doc in query.docs) {
      final data = doc.data();
      final horaString = data['hora'] as String?;

      if (horaString == null || horaString.isEmpty) continue;

      try {
        // Convertir "HH:mm" a DateTime (del día actual)
        final horaReserva = DateFormat('HH:mm').parse(horaString);
        final horaCompleta = DateTime(
          ahora.year,
          ahora.month,
          ahora.day,
          horaReserva.hour,
          horaReserva.minute,
        );

        final diferencia = ahora.difference(horaCompleta).inMinutes;

        // 3️⃣ Si la diferencia es igual o mayor al tiempoReserva, liberar el espacio
        if (diferencia >= tiempoReserva) {
          await firestore.collection('espaciosCarros').doc(doc.id).update({
            'placa': '',
            'condicion': 'Libre',
            'hora': '',
            'opcion': false, // opcional si manejas ese campo
          });
        }
      } catch (e) {
        print('Error al convertir hora en doc ${doc.id}: $e');
      }
    }
  } catch (e) {
    print('Error general en liberarReservasVencidas: $e');
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

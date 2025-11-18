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

Future<void> liberarReservasVencidasCarros() async {
  final firestore = FirebaseFirestore.instance;
  final ahora = DateTime.now();

  final query = await firestore.collection('espaciosCarros').get();

  for (var doc in query.docs) {
    final horaString = doc.data()['hora'] as String?;

    if (horaString == null || horaString.isEmpty) continue;

    try {
      // Convertir "HH:mm" a DateTime del día actual
      final horaReserva = DateFormat('HH:mm').parse(horaString);
      final horaCompleta = DateTime(
        ahora.year,
        ahora.month,
        ahora.day,
        horaReserva.hour,
        horaReserva.minute,
      );

      final diferencia = ahora.difference(horaCompleta).inMinutes;

      // Si han pasado 5 minutos o más, liberar la reserva
      if (diferencia >= 5) {
        await firestore.collection('espaciosCarros').doc(doc.id).update({
          'placa': '',
          'condicion': 'Libre',
          'hora': '',
          'opcion': false, // opcional
        });
      }
    } catch (e) {
      print('Error al convertir hora para ${doc.id}: $e');
    }
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

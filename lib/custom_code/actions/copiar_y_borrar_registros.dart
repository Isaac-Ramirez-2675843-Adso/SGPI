// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> copiarYBorrarRegistros() async {
  final firestore = FirebaseFirestore.instance;

  try {
    // Obtener todos los documentos de la colección registrosDiarios
    final registrosSnapshot =
        await firestore.collection('registrosDiarios').get();

    if (registrosSnapshot.docs.isEmpty) {
      print('No hay documentos en registrosDiarios.');
      return;
    }

    // Formateador de mes/año
    final dateFormat = DateFormat('MM/yyyy');

    // Copiar y borrar cada documento
    for (var doc in registrosSnapshot.docs) {
      final data = doc.data();

      // Obtener mes/año actual en texto
      final fechaTexto = dateFormat.format(DateTime.now());

      // Crear el documento en 'arqueo' con campo 'fecha' solo mes/año
      await firestore.collection('arqueo').add({
        ...data,
        'fecha': fechaTexto, // ej: "10/2025"
      });

      // Borrar el documento original
      await firestore.collection('registrosDiarios').doc(doc.id).delete();
    }

    print('Documentos copiados con fecha (mes/año) y eliminados exitosamente.');
  } catch (e) {
    print('Error al copiar y borrar registros: $e');
    rethrow;
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

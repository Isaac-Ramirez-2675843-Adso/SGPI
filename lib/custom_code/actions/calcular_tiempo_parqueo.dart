// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<String> calcularTiempoParqueo(
    String horaEntrada, String horaSalida) async {
  try {
    final entradaPartes = horaEntrada.split(':');
    final salidaPartes = horaSalida.split(':');

    if (entradaPartes.length != 2 || salidaPartes.length != 2) {
      return 'Formato inválido';
    }

    final entradaHora = int.parse(entradaPartes[0]);
    final entradaMinuto = int.parse(entradaPartes[1]);

    final salidaHora = int.parse(salidaPartes[0]);
    final salidaMinuto = int.parse(salidaPartes[1]);

    final ahora = DateTime.now();
    final entrada = DateTime(
        ahora.year, ahora.month, ahora.day, entradaHora, entradaMinuto);
    final salida =
        DateTime(ahora.year, ahora.month, ahora.day, salidaHora, salidaMinuto);

    if (salida.isBefore(entrada)) {
      return 'Hora de salida menor';
    }

    final duracion = salida.difference(entrada);
    final horas = duracion.inHours;
    final minutos = duracion.inMinutes % 60;

    return '${horas}h ${minutos}m';
  } catch (e) {
    return 'Error';
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

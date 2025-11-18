// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<bool> tiempoMenorQue(
  String horaEntrada,
  String horaSalida,
  double minutosLimite,
) async {
  try {
    // Convertir las horas (formato HH:mm) a TimeOfDay
    final entrada = TimeOfDay(
      hour: int.parse(horaEntrada.split(":")[0]),
      minute: int.parse(horaEntrada.split(":")[1]),
    );
    final salida = TimeOfDay(
      hour: int.parse(horaSalida.split(":")[0]),
      minute: int.parse(horaSalida.split(":")[1]),
    );

    // Convertir a DateTime en el mismo día
    final now = DateTime.now();
    var entradaDate =
        DateTime(now.year, now.month, now.day, entrada.hour, entrada.minute);
    var salidaDate =
        DateTime(now.year, now.month, now.day, salida.hour, salida.minute);

    // Si la salida es al día siguiente (ej: entró 23:50 y salió 00:10)
    if (salidaDate.isBefore(entradaDate)) {
      salidaDate = salidaDate.add(const Duration(days: 1));
    }

    // Diferencia en minutos
    final diferencia = salidaDate.difference(entradaDate).inMinutes;

    // Retorna true si el tiempo es menor al límite
    return diferencia < minutosLimite;
  } catch (e) {
    print("Error calculando tiempo: $e");
    return false;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

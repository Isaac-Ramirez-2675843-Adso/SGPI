// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<int> calcularPrecioParqueo(
  String horaEntrada,
  String horaSalida,
  int precioHoraCarro,
  int precioHoraMoto,
  int fraccionMinutos,
  String tipoVehiculo,
) async {
  try {
    final entradaPartes = horaEntrada.split(':');
    final salidaPartes = horaSalida.split(':');

    if (entradaPartes.length != 2 || salidaPartes.length != 2) return 0;

    final entradaHora = int.parse(entradaPartes[0]);
    final entradaMinuto = int.parse(entradaPartes[1]);
    final salidaHora = int.parse(salidaPartes[0]);
    final salidaMinuto = int.parse(salidaPartes[1]);

    final hoy = DateTime.now();
    final entrada =
        DateTime(hoy.year, hoy.month, hoy.day, entradaHora, entradaMinuto);
    final salida =
        DateTime(hoy.year, hoy.month, hoy.day, salidaHora, salidaMinuto);

    if (salida.isBefore(entrada)) return 0;

    final duracion = salida.difference(entrada);
    final totalMinutos = duracion.inMinutes;

    // Cálculo de horas y minutos
    final horasCompletas = totalMinutos ~/ 60;
    final minutosRestantes = totalMinutos % 60;

    int totalHorasCobradas = horasCompletas;

    if (totalMinutos == 0) {
      totalHorasCobradas = 1; // mínimo una hora
    } else if (minutosRestantes > 0) {
      // EXCEPCIÓN: si minutos son exactamente 10, no se cobra extra
      if (minutosRestantes >= fraccionMinutos) {
        totalHorasCobradas += 1;
      }
    }

    // Asegurar mínimo 1 hora
    totalHorasCobradas = totalHorasCobradas.clamp(1, double.infinity).toInt();

    final precioHora = tipoVehiculo.toLowerCase() == 'carro'
        ? precioHoraCarro
        : precioHoraMoto;

    final totalPagar = totalHorasCobradas * precioHora;

    return totalPagar;
  } catch (e) {
    return 0;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

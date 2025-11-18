// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

String identificarPlacaCarro(String placa) {
  final placaLimpia = placa.trim().toUpperCase();

  final carroRegex = RegExp(r'^[A-Z]{3}[0-9]{3}$');

  if (carroRegex.hasMatch(placaLimpia)) {
    return 'Carro';
  } else {
    return 'Está mal digitada la placa del carro';
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

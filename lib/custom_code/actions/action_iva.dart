// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<double> actionIva(
  double total,
  double iva,
) async {
  double subtotal = total / (1 + iva / 100);
  double valorIva = total - subtotal;
  return valorIva;
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

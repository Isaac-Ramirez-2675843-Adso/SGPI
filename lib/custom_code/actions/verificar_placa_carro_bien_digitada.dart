// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<bool> verificarPlacaCarroBienDigitada(String placa) async {
  try {
    // Convertimos a mayúsculas para evitar errores de minúsculas
    final valor = placa.trim().toUpperCase();

    // Expresión regular: 3 letras seguidas de 3 números
    final regex = RegExp(r'^[A-Z]{3}[0-9]{3}$');

    // Retorna true si cumple el formato, false si no
    final esValida = regex.hasMatch(valor);

    print(esValida ? '✅ Placa válida: $valor' : '❌ Placa inválida: $valor');

    return esValida;
  } catch (e) {
    print('❌ Error verificando placa: $e');
    return false;
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

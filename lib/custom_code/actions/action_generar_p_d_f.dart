// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:typed_data';
import 'package:flutter/services.dart' show rootBundle;
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

Future actionGenerarPDF() async {
  final pdf = pw.Document();

  // Obtener todos los documentos de la colección 'imprimirEntrada'
  final querySnapshot =
      await FirebaseFirestore.instance.collection('imprimirEntrada').get();

  // Obtener el primer documento de la colección 'valores'
  final valoresSnapshot =
      await FirebaseFirestore.instance.collection('valores').limit(1).get();
  final valoresData =
      valoresSnapshot.docs.isNotEmpty ? valoresSnapshot.docs.first.data() : {};

  final horaCarro = valoresData['horaCarro'] ?? '';
  final horaMoto = valoresData['horaMoto'] ?? '';
  final fraccion = valoresData['Fraccion'] ?? '';
  final iva = valoresData['iva'] ?? '';
  final String fechaActual = DateFormat('dd/MM/yyyy').format(DateTime.now());

  // 🔹 Cargar imagen del logo desde assets
  final logo = pw.MemoryImage(
    (await rootBundle.load('assets/images/car_3988427.png'))
        .buffer
        .asUint8List(),
  );

  final List<pw.Widget> content = [
    // 🔹 Encabezado con logo y texto
    pw.Center(
      child: pw.Column(
        children: [
          pw.Image(logo, width: 60, height: 60),
          pw.SizedBox(height: 5),
          pw.Text(
            'SGPI - Sistema de Gestión de Parqueadero Inteligente',
            style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
            textAlign: pw.TextAlign.center,
          ),
          pw.Text('Isaac Ramirez', style: pw.TextStyle(fontSize: 10)),
          pw.Text('WhatsApp: 3189977355  3152781590',
              style: pw.TextStyle(fontSize: 10)),
          pw.Text('Celular: 3025981812', style: pw.TextStyle(fontSize: 10)),
          pw.Text('Fecha: $fechaActual', style: pw.TextStyle(fontSize: 10)),
        ],
      ),
    ),
    pw.Divider(),

    // 🔹 Datos de la colección "valores"
    pw.Text('Valores del Parqueo', style: pw.TextStyle(fontSize: 9)),
    pw.Text('Hora Carro: $horaCarro', style: pw.TextStyle(fontSize: 8)),
    pw.Text('Hora Moto: $horaMoto', style: pw.TextStyle(fontSize: 8)),
    pw.Text('Fracción: $fraccion', style: pw.TextStyle(fontSize: 8)),
    pw.Text('Iva: $iva', style: pw.TextStyle(fontSize: 8)),
    pw.Divider(),
  ];

  // 🔹 Datos de la colección "imprimirEntrada"
  for (final doc in querySnapshot.docs) {
    final data = doc.data();
    final placa = data['placa'] ?? '';

    content.add(pw.Text('Entrada número: ${data['numeroEntrada'] ?? ''}',
        style: pw.TextStyle(fontSize: 8)));

    content.add(
      pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text('Placa: $placa', style: pw.TextStyle(fontSize: 8)),
          pw.SizedBox(height: 8),
          pw.BarcodeWidget(
            data: placa,
            barcode: pw.Barcode.code128(),
            width: 130,
            height: 60,
          ),
        ],
      ),
    );

    content.add(
      pw.Text('Hora entrada: ${data['horaEntrada'] ?? ''}',
          style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text('Tipo: ${data['tipo'] ?? ''}', style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text('Operador: ${data['operador'] ?? ''}',
          style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text('Posición: ${data['posicion'] ?? ''}',
          style: pw.TextStyle(fontSize: 8)),
    );
  }

  // 🔹 Pie de página
  content.add(pw.SizedBox(height: 10));
  content.add(pw.Divider());
  content.add(
    pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('https://llegasoft.flutterflow.app',
            style: pw.TextStyle(fontSize: 8)),
        pw.Text('App desarrollada por:', style: pw.TextStyle(fontSize: 8)),
        pw.Text(
            'Isaac Ramirez - Tecnólogo en Análisis y Desarrollo de Software.',
            style: pw.TextStyle(fontSize: 8)),
      ],
    ),
  );

  // 🔹 Crear y mostrar el PDF
  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat(58 * PdfPageFormat.mm, 150 * PdfPageFormat.mm),
      margin: pw.EdgeInsets.all(15),
      build: (pw.Context context) => content,
    ),
  );

  final Uint8List pdfBytes = await pdf.save();

  await Printing.layoutPdf(onLayout: (format) async => pdfBytes);
}

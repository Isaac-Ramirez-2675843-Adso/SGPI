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

Future actionGenerarSalidaPDF() async {
  // Obtener todos los documentos de la colección 'imprimirEntrada'
  final pdf = pw.Document();

  final querySnapshot =
      await FirebaseFirestore.instance.collection('imprimirSalida').get();

  //final String fechaActual = DateFormat('dd/MM/yyyy').format(DateTime.now());
  // final logo = pw.MemoryImage(
  //(await rootBundle.load('assets/images/car_3988427.png'))
  //.buffer
  //.asUint8List(),
  //);
  //final formatoPesos = NumberFormat('#,##0');

  final List<pw.Widget> content = [
    //pw.Center(
    //  child: pw.Image(logo, width: 60, height: 60),
    //),
    pw.SizedBox(height: 5),
    pw.Text('SGPI - Sistema de Gestión de Parqueadero Inteligente',
        style: pw.TextStyle(fontSize: 10)),
    pw.Text('Isaac Ramirez', style: pw.TextStyle(fontSize: 10)),
    pw.Text('WhatsApp: 3189977355  3152781590',
        style: pw.TextStyle(fontSize: 10)),
    pw.Text('Celular: 3025981812', style: pw.TextStyle(fontSize: 10)),
    //pw.Text('Fecha: $fechaActual', style: pw.TextStyle(fontSize: 10)),
    pw.Divider(),
  ];
  // pw.Text('Abono: \$${formatoPesos.format(abono)}')
  // final formatoPesos = NumberFormat('#,##0');
  for (final doc in querySnapshot.docs) {
    final data = doc.data();
    final formatoPesos = NumberFormat('#,##0');
    content.add(
      pw.Text('Salida número: ${data['numeroSalida'] ?? ''}',
          style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text('Fecha: ${data['fecha'] ?? ''}',
          style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text('Placa: ${data['placa'] ?? ''}',
          style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text('Hora entrada: ${data['horaEntrada'] ?? ''}',
          style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text('Hora salida: ${data['horaSalida'] ?? ''}',
          style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text('Tipo: ${data['tipo'] ?? ''}', style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text(
          'SubTotal: ${formatoPesos.format(data['subTotal'] ?? 0.toDouble())}',
          style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text('Iva: ${formatoPesos.format(data['iva'] ?? 0.toDouble())}',
          style: pw.TextStyle(fontSize: 8)),
    );
    content.add(
      pw.Text('Total: ${formatoPesos.format(data['total'] ?? 0.toDouble())}',
          style: pw.TextStyle(fontSize: 8)),
    );
  }

  // Pie de página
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

  // Agregar al PDF
  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat(58 * PdfPageFormat.mm, 150 * PdfPageFormat.mm),
      margin: pw.EdgeInsets.all(15),
      build: (pw.Context context) => content,
    ),
  );

  final Uint8List pdfBytes = await pdf.save();

  // Mostrar el PDF
  await Printing.layoutPdf(onLayout: (format) async => pdfBytes);

  //Imprimir directamente PDF

  //await Printing.directPrintPdf(
  //onLayout: (PdfPageFormat format) async => pdfBytes,
  //name: 'entrada_parqueadero.pdf',
//);
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

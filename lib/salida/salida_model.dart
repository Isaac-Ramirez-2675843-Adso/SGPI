import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'salida_widget.dart' show SalidaWidget;
import 'package:flutter/material.dart';

class SalidaModel extends FlutterFlowModel<SalidaWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for numeroSalida widget.
  FocusNode? numeroSalidaFocusNode;
  TextEditingController? numeroSalidaTextController;
  String? Function(BuildContext, String?)? numeroSalidaTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  // State field(s) for placa widget.
  FocusNode? placaFocusNode;
  TextEditingController? placaTextController;
  String? Function(BuildContext, String?)? placaTextControllerValidator;
  String? _placaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Digite la placa es requerido';
    }

    return null;
  }

  // Stores action output result for [Custom Action - actionVerificarPlaca] action in Button widget.
  bool? resultadoExistePlaca;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  RegistrosDiariosRecord? resultadoBuscarComplementoPlaca;
  // Stores action output result for [Custom Action - calcularTiempoParqueo] action in Button widget.
  String? resultadoCalcularTiempoParqueo;
  // Stores action output result for [Custom Action - tiempoMenorQue] action in Button widget.
  bool? resultadoTiempoMenorQue;
  // Stores action output result for [Custom Action - calcularPrecioParqueo] action in Button widget.
  int? resultadoCalcularPrecioParqueo;
  // Stores action output result for [Custom Action - actionSubtotal] action in Button widget.
  double? resultadoActionSubTotal;
  // Stores action output result for [Custom Action - actionIva] action in Button widget.
  double? resultadoActionIva;
  // Stores action output result for [Custom Action - actionDeterminarTipo] action in Button widget.
  bool? resultadoDeterminarTipo;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  EspaciosCarrosRecord? posicionCarroFalso;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ParqueadosCarrosRecord? borraParqueadosCarros;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ParqueadosRecord? borraParqueados;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  EspaciosMotosRecord? posicionMotosFalso;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ParqueadosMotosRecord? borraPaqueadosMotos;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ParqueadosRecord? borraParqueadosM;
  var codigoBarras = '';
  // State field(s) for tiempoParqueado widget.
  FocusNode? tiempoParqueadoFocusNode;
  TextEditingController? tiempoParqueadoTextController;
  String? Function(BuildContext, String?)?
      tiempoParqueadoTextControllerValidator;
  // State field(s) for subTotal widget.
  FocusNode? subTotalFocusNode;
  TextEditingController? subTotalTextController;
  String? Function(BuildContext, String?)? subTotalTextControllerValidator;
  // State field(s) for iva2 widget.
  FocusNode? iva2FocusNode;
  TextEditingController? iva2TextController;
  String? Function(BuildContext, String?)? iva2TextControllerValidator;
  // State field(s) for total widget.
  FocusNode? totalFocusNode;
  TextEditingController? totalTextController;
  String? Function(BuildContext, String?)? totalTextControllerValidator;
  // State field(s) for horaSalida widget.
  FocusNode? horaSalidaFocusNode;
  TextEditingController? horaSalidaTextController;
  String? Function(BuildContext, String?)? horaSalidaTextControllerValidator;
  // State field(s) for posicion widget.
  FocusNode? posicionFocusNode;
  TextEditingController? posicionTextController;
  String? Function(BuildContext, String?)? posicionTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  ContadoresRecord? reusltadoContadores;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  ImprimirSalidaRecord? resultadoBorrarSalida;

  @override
  void initState(BuildContext context) {
    placaTextControllerValidator = _placaTextControllerValidator;
  }

  @override
  void dispose() {
    numeroSalidaFocusNode?.dispose();
    numeroSalidaTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController2?.dispose();

    textFieldFocusNode2?.dispose();
    textController3?.dispose();

    textFieldFocusNode3?.dispose();
    textController4?.dispose();

    textFieldFocusNode4?.dispose();
    textController5?.dispose();

    placaFocusNode?.dispose();
    placaTextController?.dispose();

    tiempoParqueadoFocusNode?.dispose();
    tiempoParqueadoTextController?.dispose();

    subTotalFocusNode?.dispose();
    subTotalTextController?.dispose();

    iva2FocusNode?.dispose();
    iva2TextController?.dispose();

    totalFocusNode?.dispose();
    totalTextController?.dispose();

    horaSalidaFocusNode?.dispose();
    horaSalidaTextController?.dispose();

    posicionFocusNode?.dispose();
    posicionTextController?.dispose();
  }
}

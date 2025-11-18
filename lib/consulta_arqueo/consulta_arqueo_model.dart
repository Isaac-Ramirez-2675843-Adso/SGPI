import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'consulta_arqueo_widget.dart' show ConsultaArqueoWidget;
import 'package:flutter/material.dart';

class ConsultaArqueoModel extends FlutterFlowModel<ConsultaArqueoWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Mes y año requerido';
    }

    if (!RegExp('^(0[1-9]|1[0-2])\\/\\d{4}\$').hasMatch(val)) {
      return '01/2025 y Enter.';
    }
    return null;
  }

  List<ArqueoRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {
    textControllerValidator = _textControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

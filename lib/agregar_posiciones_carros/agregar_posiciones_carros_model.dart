import '/flutter_flow/flutter_flow_util.dart';
import 'agregar_posiciones_carros_widget.dart'
    show AgregarPosicionesCarrosWidget;
import 'package:flutter/material.dart';

class AgregarPosicionesCarrosModel
    extends FlutterFlowModel<AgregarPosicionesCarrosWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Agregar posición is required';
    }

    return null;
  }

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

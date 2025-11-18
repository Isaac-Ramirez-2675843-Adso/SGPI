import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'entrada_carros_widget.dart' show EntradaCarrosWidget;
import 'package:flutter/material.dart';

class EntradaCarrosModel extends FlutterFlowModel<EntradaCarrosWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for placa widget.
  FocusNode? placaFocusNode;
  TextEditingController? placaTextController;
  String? Function(BuildContext, String?)? placaTextControllerValidator;
  String? _placaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Placa requerida';
    }

    return null;
  }

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Stores action output result for [Custom Action - identificarPlacaCarro] action in ButtonAgregar widget.
  String? resultadoIdentificarTipo;
  // Stores action output result for [Custom Action - actionVerificarPlaca] action in ButtonAgregar widget.
  bool? resultadoExiste;

  @override
  void initState(BuildContext context) {
    placaTextControllerValidator = _placaTextControllerValidator;
  }

  @override
  void dispose() {
    placaFocusNode?.dispose();
    placaTextController?.dispose();
  }
}

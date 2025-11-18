import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'placa_motos_clientes_widget.dart' show PlacaMotosClientesWidget;
import 'package:flutter/material.dart';

class PlacaMotosClientesModel
    extends FlutterFlowModel<PlacaMotosClientesWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  String? _textControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Placa es requerida';
    }

    return null;
  }

  // Stores action output result for [Custom Action - identificarPlacaMoto] action in Button widget.
  String? resultadoBienEscritaPlacaMoto;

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

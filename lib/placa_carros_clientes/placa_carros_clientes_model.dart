import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'placa_carros_clientes_widget.dart' show PlacaCarrosClientesWidget;
import 'package:flutter/material.dart';

class PlacaCarrosClientesModel
    extends FlutterFlowModel<PlacaCarrosClientesWidget> {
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

  // Stores action output result for [Custom Action - identificarPlacaCarro] action in Button widget.
  String? resultadoBienEscritaPlacaCarro;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ValoresRecord? resultadoValorTiempoReserva;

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

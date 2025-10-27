import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'carrinho_t_widget.dart' show CarrinhoTWidget;
import 'package:flutter/material.dart';

class CarrinhoTModel extends FlutterFlowModel<CarrinhoTWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (FreteValorPAC)] action in Button widget.
  ApiCallResponse? apiResultin6;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

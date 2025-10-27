import '/flutter_flow/flutter_flow_util.dart';
import 'text_input_field_widget.dart' show TextInputFieldWidget;
import 'package:flutter/material.dart';

class TextInputFieldModel extends FlutterFlowModel<TextInputFieldWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}

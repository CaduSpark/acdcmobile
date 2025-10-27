import '/flutter_flow/flutter_flow_util.dart';
import 'description_input_field_widget.dart' show DescriptionInputFieldWidget;
import 'package:flutter/material.dart';

class DescriptionInputFieldModel
    extends FlutterFlowModel<DescriptionInputFieldWidget> {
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

import '/flutter_flow/flutter_flow_util.dart';
import 'email_input_field_widget.dart' show EmailInputFieldWidget;
import 'package:flutter/material.dart';

class EmailInputFieldModel extends FlutterFlowModel<EmailInputFieldWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailFocusNode?.dispose();
    emailTextController?.dispose();
  }
}

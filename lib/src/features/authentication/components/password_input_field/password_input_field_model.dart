import '/flutter_flow/flutter_flow_util.dart';
import 'password_input_field_widget.dart' show PasswordInputFieldWidget;
import 'package:flutter/material.dart';

class PasswordInputFieldModel
    extends FlutterFlowModel<PasswordInputFieldWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Senha widget.
  FocusNode? senhaFocusNode;
  TextEditingController? senhaTextController;
  late bool senhaVisibility;
  String? Function(BuildContext, String?)? senhaTextControllerValidator;

  @override
  void initState(BuildContext context) {
    senhaVisibility = false;
  }

  @override
  void dispose() {
    senhaFocusNode?.dispose();
    senhaTextController?.dispose();
  }
}

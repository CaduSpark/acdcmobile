import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'cadastro_new_widget.dart' show CadastroNewWidget;
import 'package:flutter/material.dart';

class CadastroNewModel extends FlutterFlowModel<CadastroNewWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for name-cadastro widget.
  FocusNode? nameCadastroFocusNode;
  TextEditingController? nameCadastroTextController;
  String? Function(BuildContext, String?)? nameCadastroTextControllerValidator;
  // State field(s) for sobrenome-cadastro widget.
  FocusNode? sobrenomeCadastroFocusNode;
  TextEditingController? sobrenomeCadastroTextController;
  String? Function(BuildContext, String?)?
      sobrenomeCadastroTextControllerValidator;
  // State field(s) for telefone-cadastro widget.
  FocusNode? telefoneCadastroFocusNode;
  TextEditingController? telefoneCadastroTextController;
  String? Function(BuildContext, String?)?
      telefoneCadastroTextControllerValidator;
  // State field(s) for emailAddress widget.
  FocusNode? emailAddressFocusNode;
  TextEditingController? emailAddressTextController;
  String? Function(BuildContext, String?)? emailAddressTextControllerValidator;
  // State field(s) for password widget.
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  // State field(s) for passwordConfirm widget.
  FocusNode? passwordConfirmFocusNode;
  TextEditingController? passwordConfirmTextController;
  late bool passwordConfirmVisibility;
  String? Function(BuildContext, String?)?
      passwordConfirmTextControllerValidator;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
    passwordConfirmVisibility = false;
  }

  @override
  void dispose() {
    nameCadastroFocusNode?.dispose();
    nameCadastroTextController?.dispose();

    sobrenomeCadastroFocusNode?.dispose();
    sobrenomeCadastroTextController?.dispose();

    telefoneCadastroFocusNode?.dispose();
    telefoneCadastroTextController?.dispose();

    emailAddressFocusNode?.dispose();
    emailAddressTextController?.dispose();

    passwordFocusNode?.dispose();
    passwordTextController?.dispose();

    passwordConfirmFocusNode?.dispose();
    passwordConfirmTextController?.dispose();
  }
}

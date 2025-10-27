import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/spacer/spacer_widget.dart';
import '/src/features/authentication/components/auth_methods_divider/auth_methods_divider_widget.dart';
import '/src/features/authentication/components/social_auth_button/social_auth_button_widget.dart';
import '/index.dart';
import 'login_page_widget.dart' show LoginPageWidget;
import 'package:flutter/material.dart';

class LoginPageModel extends FlutterFlowModel<LoginPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  // Model for spacer component.
  late SpacerModel spacerModel1;
  // State field(s) for Senha widget.
  FocusNode? senhaFocusNode;
  TextEditingController? senhaTextController;
  late bool senhaVisibility;
  String? Function(BuildContext, String?)? senhaTextControllerValidator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Model for AuthDivider.
  late AuthMethodsDividerModel authDividerModel;
  // Model for GoogleButton.
  late SocialAuthButtonModel googleButtonModel;
  // Model for spacer component.
  late SpacerModel spacerModel2;

  @override
  void initState(BuildContext context) {
    spacerModel1 = createModel(context, () => SpacerModel());
    senhaVisibility = false;
    authDividerModel = createModel(context, () => AuthMethodsDividerModel());
    googleButtonModel = createModel(context, () => SocialAuthButtonModel());
    spacerModel2 = createModel(context, () => SpacerModel());
  }

  @override
  void dispose() {
    emailFocusNode?.dispose();
    emailTextController?.dispose();

    spacerModel1.dispose();
    senhaFocusNode?.dispose();
    senhaTextController?.dispose();

    authDividerModel.dispose();
    googleButtonModel.dispose();
    spacerModel2.dispose();
  }
}

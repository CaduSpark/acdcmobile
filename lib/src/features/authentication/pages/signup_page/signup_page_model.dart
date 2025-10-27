import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/custom_button/custom_button_widget.dart';
import '/src/app_components/spacer/spacer_widget.dart';
import '/src/features/authentication/components/auth_methods_divider/auth_methods_divider_widget.dart';
import '/src/features/authentication/components/email_input_field/email_input_field_widget.dart';
import '/src/features/authentication/components/password_input_field/password_input_field_widget.dart';
import '/src/features/authentication/components/social_auth_button/social_auth_button_widget.dart';
import '/src/features/authentication/components/user_name_input_field/user_name_input_field_widget.dart';
import '/index.dart';
import 'signup_page_widget.dart' show SignupPageWidget;
import 'package:flutter/material.dart';

class SignupPageModel extends FlutterFlowModel<SignupPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for spacer component.
  late SpacerModel spacerModel1;
  // Model for UserNameField.
  late UserNameInputFieldModel userNameFieldModel;
  // Model for EmailField.
  late EmailInputFieldModel emailFieldModel;
  // Model for PasswordField.
  late PasswordInputFieldModel passwordFieldModel;
  // Model for ConfirmPasswordField.
  late PasswordInputFieldModel confirmPasswordFieldModel;
  // Model for SignUpButton.
  late CustomButtonModel signUpButtonModel;
  // Model for AuthDivider.
  late AuthMethodsDividerModel authDividerModel;
  // Model for GoogleButton.
  late SocialAuthButtonModel googleButtonModel;
  // Model for FacebookButton.
  late SocialAuthButtonModel facebookButtonModel;
  // Model for spacer component.
  late SpacerModel spacerModel2;

  @override
  void initState(BuildContext context) {
    spacerModel1 = createModel(context, () => SpacerModel());
    userNameFieldModel = createModel(context, () => UserNameInputFieldModel());
    emailFieldModel = createModel(context, () => EmailInputFieldModel());
    passwordFieldModel = createModel(context, () => PasswordInputFieldModel());
    confirmPasswordFieldModel =
        createModel(context, () => PasswordInputFieldModel());
    signUpButtonModel = createModel(context, () => CustomButtonModel());
    authDividerModel = createModel(context, () => AuthMethodsDividerModel());
    googleButtonModel = createModel(context, () => SocialAuthButtonModel());
    facebookButtonModel = createModel(context, () => SocialAuthButtonModel());
    spacerModel2 = createModel(context, () => SpacerModel());
  }

  @override
  void dispose() {
    spacerModel1.dispose();
    userNameFieldModel.dispose();
    emailFieldModel.dispose();
    passwordFieldModel.dispose();
    confirmPasswordFieldModel.dispose();
    signUpButtonModel.dispose();
    authDividerModel.dispose();
    googleButtonModel.dispose();
    facebookButtonModel.dispose();
    spacerModel2.dispose();
  }
}

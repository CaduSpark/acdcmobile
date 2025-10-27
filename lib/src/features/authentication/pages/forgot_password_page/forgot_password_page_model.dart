import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/custom_button/custom_button_widget.dart';
import '/src/app_components/spacer/spacer_widget.dart';
import '/src/features/authentication/components/email_input_field/email_input_field_widget.dart';
import '/index.dart';
import 'forgot_password_page_widget.dart' show ForgotPasswordPageWidget;
import 'package:flutter/material.dart';

class ForgotPasswordPageModel
    extends FlutterFlowModel<ForgotPasswordPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for spacer component.
  late SpacerModel spacerModel1;
  // Model for EmailField.
  late EmailInputFieldModel emailFieldModel;
  // Model for ConfirmButton.
  late CustomButtonModel confirmButtonModel;
  // Model for spacer component.
  late SpacerModel spacerModel2;

  @override
  void initState(BuildContext context) {
    spacerModel1 = createModel(context, () => SpacerModel());
    emailFieldModel = createModel(context, () => EmailInputFieldModel());
    confirmButtonModel = createModel(context, () => CustomButtonModel());
    spacerModel2 = createModel(context, () => SpacerModel());
  }

  @override
  void dispose() {
    spacerModel1.dispose();
    emailFieldModel.dispose();
    confirmButtonModel.dispose();
    spacerModel2.dispose();
  }
}

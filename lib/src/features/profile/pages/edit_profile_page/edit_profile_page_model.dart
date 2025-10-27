import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/custom_button/custom_button_widget.dart';
import '/src/features/authentication/components/description_input_field/description_input_field_widget.dart';
import '/src/features/authentication/components/email_input_field/email_input_field_widget.dart';
import '/src/features/authentication/components/user_name_input_field/user_name_input_field_widget.dart';
import 'edit_profile_page_widget.dart' show EditProfilePageWidget;
import 'package:flutter/material.dart';

class EditProfilePageModel extends FlutterFlowModel<EditProfilePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for UserNameField.
  late UserNameInputFieldModel userNameFieldModel;
  // Model for EmailField.
  late EmailInputFieldModel emailFieldModel;
  // Model for DescriptionField.
  late DescriptionInputFieldModel descriptionFieldModel;
  // Model for UpdateButton.
  late CustomButtonModel updateButtonModel;

  @override
  void initState(BuildContext context) {
    userNameFieldModel = createModel(context, () => UserNameInputFieldModel());
    emailFieldModel = createModel(context, () => EmailInputFieldModel());
    descriptionFieldModel =
        createModel(context, () => DescriptionInputFieldModel());
    updateButtonModel = createModel(context, () => CustomButtonModel());
  }

  @override
  void dispose() {
    userNameFieldModel.dispose();
    emailFieldModel.dispose();
    descriptionFieldModel.dispose();
    updateButtonModel.dispose();
  }
}

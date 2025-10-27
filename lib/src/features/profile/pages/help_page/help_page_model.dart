import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/custom_button/custom_button_widget.dart';
import '/src/app_components/spacer/spacer_widget.dart';
import '/src/features/authentication/components/description_input_field/description_input_field_widget.dart';
import 'help_page_widget.dart' show HelpPageWidget;
import 'package:flutter/material.dart';

class HelpPageModel extends FlutterFlowModel<HelpPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for DescriptionField.
  late DescriptionInputFieldModel descriptionFieldModel;
  // Model for spacer component.
  late SpacerModel spacerModel;
  // Model for SubmitButton.
  late CustomButtonModel submitButtonModel;

  @override
  void initState(BuildContext context) {
    descriptionFieldModel =
        createModel(context, () => DescriptionInputFieldModel());
    spacerModel = createModel(context, () => SpacerModel());
    submitButtonModel = createModel(context, () => CustomButtonModel());
  }

  @override
  void dispose() {
    descriptionFieldModel.dispose();
    spacerModel.dispose();
    submitButtonModel.dispose();
  }
}

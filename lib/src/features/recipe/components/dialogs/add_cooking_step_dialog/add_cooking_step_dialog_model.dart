import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/custom_button/custom_button_widget.dart';
import '/src/app_components/custom_button_outlined/custom_button_outlined_widget.dart';
import '/src/features/recipe/components/text_input_field/text_input_field_widget.dart';
import 'add_cooking_step_dialog_widget.dart' show AddCookingStepDialogWidget;
import 'package:flutter/material.dart';

class AddCookingStepDialogModel
    extends FlutterFlowModel<AddCookingStepDialogWidget> {
  ///  Local state fields for this component.

  RecipeStepStruct? step;
  void updateStepStruct(Function(RecipeStepStruct) updateFn) {
    updateFn(step ??= RecipeStepStruct());
  }

  ///  State fields for stateful widgets in this component.

  // Model for StepTitleInput.
  late TextInputFieldModel stepTitleInputModel;
  // Model for StepDetailsInput.
  late TextInputFieldModel stepDetailsInputModel;
  // Model for CancelButton.
  late CustomButtonOutlinedModel cancelButtonModel;
  // Model for AddButton.
  late CustomButtonModel addButtonModel;

  @override
  void initState(BuildContext context) {
    stepTitleInputModel = createModel(context, () => TextInputFieldModel());
    stepDetailsInputModel = createModel(context, () => TextInputFieldModel());
    cancelButtonModel = createModel(context, () => CustomButtonOutlinedModel());
    addButtonModel = createModel(context, () => CustomButtonModel());
  }

  @override
  void dispose() {
    stepTitleInputModel.dispose();
    stepDetailsInputModel.dispose();
    cancelButtonModel.dispose();
    addButtonModel.dispose();
  }
}

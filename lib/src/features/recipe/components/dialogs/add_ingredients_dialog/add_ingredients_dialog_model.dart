import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/custom_button/custom_button_widget.dart';
import '/src/app_components/custom_button_outlined/custom_button_outlined_widget.dart';
import '/src/features/recipe/components/text_input_field/text_input_field_widget.dart';
import 'add_ingredients_dialog_widget.dart' show AddIngredientsDialogWidget;
import 'package:flutter/material.dart';

class AddIngredientsDialogModel
    extends FlutterFlowModel<AddIngredientsDialogWidget> {
  ///  Local state fields for this component.

  RecipeIngredientStruct? ingredient;
  void updateIngredientStruct(Function(RecipeIngredientStruct) updateFn) {
    updateFn(ingredient ??= RecipeIngredientStruct());
  }

  ///  State fields for stateful widgets in this component.

  // Model for TitleInput.
  late TextInputFieldModel titleInputModel;
  // Model for QuantityInput.
  late TextInputFieldModel quantityInputModel;
  // Model for CancelButton.
  late CustomButtonOutlinedModel cancelButtonModel;
  // Model for AddButton.
  late CustomButtonModel addButtonModel;

  @override
  void initState(BuildContext context) {
    titleInputModel = createModel(context, () => TextInputFieldModel());
    quantityInputModel = createModel(context, () => TextInputFieldModel());
    cancelButtonModel = createModel(context, () => CustomButtonOutlinedModel());
    addButtonModel = createModel(context, () => CustomButtonModel());
  }

  @override
  void dispose() {
    titleInputModel.dispose();
    quantityInputModel.dispose();
    cancelButtonModel.dispose();
    addButtonModel.dispose();
  }
}

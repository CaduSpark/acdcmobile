import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/custom_button/custom_button_widget.dart';
import '/src/app_components/custom_button_outlined/custom_button_outlined_widget.dart';
import '/src/features/recipe/components/add_ingredient_tile/add_ingredient_tile_widget.dart';
import '/src/features/recipe/components/add_step_tile/add_step_tile_widget.dart';
import '/index.dart';
import 'carrinho_widget.dart' show CarrinhoWidget;
import 'package:flutter/material.dart';

class CarrinhoModel extends FlutterFlowModel<CarrinhoWidget> {
  ///  Local state fields for this page.

  RecipeStruct? recipe;
  void updateRecipeStruct(Function(RecipeStruct) updateFn) {
    updateFn(recipe ??= RecipeStruct());
  }

  String difficultyValue = 'Easy';

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Models for AddIngredientTileWidget.
  late FlutterFlowDynamicModels<AddIngredientTileModel>
      addIngredientTileWidgetModels;
  // Models for AddStepTileWidget.
  late FlutterFlowDynamicModels<AddStepTileModel> addStepTileWidgetModels;
  // Model for BackButton.
  late CustomButtonOutlinedModel backButtonModel;
  // Model for NextButton.
  late CustomButtonModel nextButtonModel1;
  // Model for NextButton.
  late CustomButtonModel nextButtonModel2;

  @override
  void initState(BuildContext context) {
    addIngredientTileWidgetModels =
        FlutterFlowDynamicModels(() => AddIngredientTileModel());
    addStepTileWidgetModels =
        FlutterFlowDynamicModels(() => AddStepTileModel());
    backButtonModel = createModel(context, () => CustomButtonOutlinedModel());
    nextButtonModel1 = createModel(context, () => CustomButtonModel());
    nextButtonModel2 = createModel(context, () => CustomButtonModel());
  }

  @override
  void dispose() {
    addIngredientTileWidgetModels.dispose();
    addStepTileWidgetModels.dispose();
    backButtonModel.dispose();
    nextButtonModel1.dispose();
    nextButtonModel2.dispose();
  }
}

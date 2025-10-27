import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/features/home/components/recommended_recipe_grid_item/recommended_recipe_grid_item_widget.dart';
import 'foodii_recommended_page_widget.dart' show FoodiiRecommendedPageWidget;
import 'package:flutter/material.dart';

class FoodiiRecommendedPageModel
    extends FlutterFlowModel<FoodiiRecommendedPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SearchBarFoodiiRecommended.
  late HomeSearchBarModel searchBarFoodiiRecommendedModel;
  // Models for recommended_recipe_grid_item dynamic component.
  late FlutterFlowDynamicModels<RecommendedRecipeGridItemModel>
      recommendedRecipeGridItemModels;

  @override
  void initState(BuildContext context) {
    searchBarFoodiiRecommendedModel =
        createModel(context, () => HomeSearchBarModel());
    recommendedRecipeGridItemModels =
        FlutterFlowDynamicModels(() => RecommendedRecipeGridItemModel());
  }

  @override
  void dispose() {
    searchBarFoodiiRecommendedModel.dispose();
    recommendedRecipeGridItemModels.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/features/explore/components/best_recipe_tile_01/best_recipe_tile01_widget.dart';
import 'best_recipes_page_widget.dart' show BestRecipesPageWidget;
import 'package:flutter/material.dart';

class BestRecipesPageModel extends FlutterFlowModel<BestRecipesPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SearchBarBestRecipe.
  late HomeSearchBarModel searchBarBestRecipeModel;
  // Models for best_recipe_tile_01 dynamic component.
  late FlutterFlowDynamicModels<BestRecipeTile01Model> bestRecipeTile01Models;

  @override
  void initState(BuildContext context) {
    searchBarBestRecipeModel = createModel(context, () => HomeSearchBarModel());
    bestRecipeTile01Models =
        FlutterFlowDynamicModels(() => BestRecipeTile01Model());
  }

  @override
  void dispose() {
    searchBarBestRecipeModel.dispose();
    bestRecipeTile01Models.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/features/explore/components/chef_recipe_grid_item/chef_recipe_grid_item_widget.dart';
import 'chef_all_recipes_page_widget.dart' show ChefAllRecipesPageWidget;
import 'package:flutter/material.dart';

class ChefAllRecipesPageModel
    extends FlutterFlowModel<ChefAllRecipesPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SearchBarChefRecipe.
  late HomeSearchBarModel searchBarChefRecipeModel;
  // Models for chef_recipe_grid_item dynamic component.
  late FlutterFlowDynamicModels<ChefRecipeGridItemModel>
      chefRecipeGridItemModels;

  @override
  void initState(BuildContext context) {
    searchBarChefRecipeModel = createModel(context, () => HomeSearchBarModel());
    chefRecipeGridItemModels =
        FlutterFlowDynamicModels(() => ChefRecipeGridItemModel());
  }

  @override
  void dispose() {
    searchBarChefRecipeModel.dispose();
    chefRecipeGridItemModels.dispose();
  }
}

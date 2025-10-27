import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/food_category_chip/food_category_chip_widget.dart';
import '/src/app_components/header/header_widget.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/app_components/spacer/spacer_widget.dart';
import '/src/features/explore/components/best_recipe_tile/best_recipe_tile_widget.dart';
import '/src/features/explore/components/explore_chef_tile/explore_chef_tile_widget.dart';
import '/index.dart';
import 'explore_page_widget.dart' show ExplorePageWidget;
import 'package:flutter/material.dart';

class ExplorePageModel extends FlutterFlowModel<ExplorePageWidget> {
  ///  Local state fields for this page.

  String selectedCategory01 = 'Chinese';

  ///  State fields for stateful widgets in this page.

  // Model for ExploreSearchBar.
  late HomeSearchBarModel exploreSearchBarModel;
  // Models for CategoryChip.
  late FlutterFlowDynamicModels<FoodCategoryChipModel> categoryChipModels;
  // Model for PopularChefsHeading.
  late HeaderModel popularChefsHeadingModel;
  // Models for ChefTileExplore.
  late FlutterFlowDynamicModels<ExploreChefTileModel> chefTileExploreModels;
  // Model for BestRecipesHeading.
  late HeaderModel bestRecipesHeadingModel;
  // Models for BestRecipeTileWidget.
  late FlutterFlowDynamicModels<BestRecipeTileModel> bestRecipeTileWidgetModels;
  // Model for spacer component.
  late SpacerModel spacerModel;

  @override
  void initState(BuildContext context) {
    exploreSearchBarModel = createModel(context, () => HomeSearchBarModel());
    categoryChipModels =
        FlutterFlowDynamicModels(() => FoodCategoryChipModel());
    popularChefsHeadingModel = createModel(context, () => HeaderModel());
    chefTileExploreModels =
        FlutterFlowDynamicModels(() => ExploreChefTileModel());
    bestRecipesHeadingModel = createModel(context, () => HeaderModel());
    bestRecipeTileWidgetModels =
        FlutterFlowDynamicModels(() => BestRecipeTileModel());
    spacerModel = createModel(context, () => SpacerModel());
  }

  @override
  void dispose() {
    exploreSearchBarModel.dispose();
    categoryChipModels.dispose();
    popularChefsHeadingModel.dispose();
    chefTileExploreModels.dispose();
    bestRecipesHeadingModel.dispose();
    bestRecipeTileWidgetModels.dispose();
    spacerModel.dispose();
  }
}

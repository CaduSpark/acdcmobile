import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/food_category_chip/food_category_chip_widget.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/features/home/components/trending_recipe_grid_item/trending_recipe_grid_item_widget.dart';
import 'compra_rapida_widget.dart' show CompraRapidaWidget;
import 'package:flutter/material.dart';

class CompraRapidaModel extends FlutterFlowModel<CompraRapidaWidget> {
  ///  Local state fields for this page.

  String selectedCategory = 'Chinese';

  ///  State fields for stateful widgets in this page.

  // Model for SearchBarFavourites.
  late HomeSearchBarModel searchBarFavouritesModel;
  // Models for CategoryChip.
  late FlutterFlowDynamicModels<FoodCategoryChipModel> categoryChipModels;
  // Models for FavouritesGridItem.
  late FlutterFlowDynamicModels<TrendingRecipeGridItemModel>
      favouritesGridItemModels;

  @override
  void initState(BuildContext context) {
    searchBarFavouritesModel = createModel(context, () => HomeSearchBarModel());
    categoryChipModels =
        FlutterFlowDynamicModels(() => FoodCategoryChipModel());
    favouritesGridItemModels =
        FlutterFlowDynamicModels(() => TrendingRecipeGridItemModel());
  }

  @override
  void dispose() {
    searchBarFavouritesModel.dispose();
    categoryChipModels.dispose();
    favouritesGridItemModels.dispose();
  }
}

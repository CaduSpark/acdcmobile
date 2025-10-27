import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/header/header_widget.dart';
import '/src/features/explore/components/chef_food_category_chip/chef_food_category_chip_widget.dart';
import '/src/features/explore/components/chef_info/chef_info_widget.dart';
import '/src/features/explore/components/chef_recipe_tile/chef_recipe_tile_widget.dart';
import '/index.dart';
import 'chef_details_page_widget.dart' show ChefDetailsPageWidget;
import 'package:flutter/material.dart';

class ChefDetailsPageModel extends FlutterFlowModel<ChefDetailsPageWidget> {
  ///  Local state fields for this page.

  bool showDescription = false;

  ///  State fields for stateful widgets in this page.

  // Model for ChefInfoWidget.
  late ChefInfoModel chefInfoWidgetModel;
  // Models for ChefFoodCategory.
  late FlutterFlowDynamicModels<ChefFoodCategoryChipModel>
      chefFoodCategoryModels;
  // Model for ChefDescriptionHeading.
  late HeaderModel chefDescriptionHeadingModel;
  // Model for ChefRecipesHeading.
  late HeaderModel chefRecipesHeadingModel;
  // Models for ChefRecipeTileWidget.
  late FlutterFlowDynamicModels<ChefRecipeTileModel> chefRecipeTileWidgetModels;

  @override
  void initState(BuildContext context) {
    chefInfoWidgetModel = createModel(context, () => ChefInfoModel());
    chefFoodCategoryModels =
        FlutterFlowDynamicModels(() => ChefFoodCategoryChipModel());
    chefDescriptionHeadingModel = createModel(context, () => HeaderModel());
    chefRecipesHeadingModel = createModel(context, () => HeaderModel());
    chefRecipeTileWidgetModels =
        FlutterFlowDynamicModels(() => ChefRecipeTileModel());
  }

  @override
  void dispose() {
    chefInfoWidgetModel.dispose();
    chefFoodCategoryModels.dispose();
    chefDescriptionHeadingModel.dispose();
    chefRecipesHeadingModel.dispose();
    chefRecipeTileWidgetModels.dispose();
  }
}

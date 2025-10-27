import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/custom_icon_button/custom_icon_button_widget.dart';
import '/src/app_components/header/header_widget.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/app_components/spacer/spacer_widget.dart';
import '/src/features/home/components/recommended_recipe_item/recommended_recipe_item_widget.dart';
import '/src/features/home/components/trending_recipe_item/trending_recipe_item_widget.dart';
import '/index.dart';
import 'inicio_widget.dart' show InicioWidget;
import 'package:flutter/material.dart';

class InicioModel extends FlutterFlowModel<InicioWidget> {
  ///  Local state fields for this page.

  String selectedCategory = 'Chinese';

  ///  State fields for stateful widgets in this page.

  // Model for NotificationsIcon.
  late CustomIconButtonModel notificationsIconModel;
  // Model for HomeSearchBarNew.
  late HomeSearchBarModel homeSearchBarNewModel;
  // State field(s) for RecommendationsPageView widget.
  PageController? recommendationsPageViewController;

  int get recommendationsPageViewCurrentIndex =>
      recommendationsPageViewController != null &&
              recommendationsPageViewController!.hasClients &&
              recommendationsPageViewController!.page != null
          ? recommendationsPageViewController!.page!.round()
          : 0;
  // Models for RecommendedRecipeItemWidget.
  late FlutterFlowDynamicModels<RecommendedRecipeItemModel>
      recommendedRecipeItemWidgetModels;
  // Model for TrendingRecipesHeading.
  late HeaderModel trendingRecipesHeadingModel;
  // Models for TrendingRecipeItemWidget.
  late FlutterFlowDynamicModels<TrendingRecipeItemModel>
      trendingRecipeItemWidgetModels;
  // Model for spacer component.
  late SpacerModel spacerModel;

  @override
  void initState(BuildContext context) {
    notificationsIconModel =
        createModel(context, () => CustomIconButtonModel());
    homeSearchBarNewModel = createModel(context, () => HomeSearchBarModel());
    recommendedRecipeItemWidgetModels =
        FlutterFlowDynamicModels(() => RecommendedRecipeItemModel());
    trendingRecipesHeadingModel = createModel(context, () => HeaderModel());
    trendingRecipeItemWidgetModels =
        FlutterFlowDynamicModels(() => TrendingRecipeItemModel());
    spacerModel = createModel(context, () => SpacerModel());
  }

  @override
  void dispose() {
    notificationsIconModel.dispose();
    homeSearchBarNewModel.dispose();
    recommendedRecipeItemWidgetModels.dispose();
    trendingRecipesHeadingModel.dispose();
    trendingRecipeItemWidgetModels.dispose();
    spacerModel.dispose();
  }
}

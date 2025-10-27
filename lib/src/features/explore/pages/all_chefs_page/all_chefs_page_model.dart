import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/features/explore/components/chef_tile/chef_tile_widget.dart';
import 'all_chefs_page_widget.dart' show AllChefsPageWidget;
import 'package:flutter/material.dart';

class AllChefsPageModel extends FlutterFlowModel<AllChefsPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SearchBarAllChefs.
  late HomeSearchBarModel searchBarAllChefsModel;
  // Models for chef_tile dynamic component.
  late FlutterFlowDynamicModels<ChefTileModel> chefTileModels;

  @override
  void initState(BuildContext context) {
    searchBarAllChefsModel = createModel(context, () => HomeSearchBarModel());
    chefTileModels = FlutterFlowDynamicModels(() => ChefTileModel());
  }

  @override
  void dispose() {
    searchBarAllChefsModel.dispose();
    chefTileModels.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/index.dart';
import 'lista_produtos_widget.dart' show ListaProdutosWidget;
import 'package:flutter/material.dart';

class ListaProdutosModel extends FlutterFlowModel<ListaProdutosWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SearchBarTrendingRecipe.
  late HomeSearchBarModel searchBarTrendingRecipeModel;

  @override
  void initState(BuildContext context) {
    searchBarTrendingRecipeModel =
        createModel(context, () => HomeSearchBarModel());
  }

  @override
  void dispose() {
    searchBarTrendingRecipeModel.dispose();
  }
}

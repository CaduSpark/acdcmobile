import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/features/explore/components/chef_recipe_grid_item/chef_recipe_grid_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'chef_all_recipes_page_model.dart';
export 'chef_all_recipes_page_model.dart';

class ChefAllRecipesPageWidget extends StatefulWidget {
  const ChefAllRecipesPageWidget({super.key});

  static String routeName = 'chef_all_recipes_page';
  static String routePath = '/chefAllRecipesPage';

  @override
  State<ChefAllRecipesPageWidget> createState() =>
      _ChefAllRecipesPageWidgetState();
}

class _ChefAllRecipesPageWidgetState extends State<ChefAllRecipesPageWidget> {
  late ChefAllRecipesPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChefAllRecipesPageModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 30.0,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
          title: Text(
            FFLocalizations.of(context).getText(
              '5alwdybk' /* Recipes */,
            ),
            style: FlutterFlowTheme.of(context).headlineSmall.override(
                  font: GoogleFonts.poppins(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 20.0),
                  child: wrapWithModel(
                    model: _model.searchBarChefRecipeModel,
                    updateCallback: () => safeSetState(() {}),
                    child: HomeSearchBarWidget(
                      hint: 'What do you want to eat?',
                    ),
                  ),
                ),
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final chefRecipeItem =
                          FFAppState().trendingRecipesList.toList();

                      return GridView.builder(
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 15.0,
                          childAspectRatio: 1.0,
                        ),
                        primary: false,
                        scrollDirection: Axis.vertical,
                        itemCount: chefRecipeItem.length,
                        itemBuilder: (context, chefRecipeItemIndex) {
                          final chefRecipeItemItem =
                              chefRecipeItem[chefRecipeItemIndex];
                          return wrapWithModel(
                            model: _model.chefRecipeGridItemModels.getModel(
                              chefRecipeItemIndex.toString(),
                              chefRecipeItemIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: ChefRecipeGridItemWidget(
                              key: Key(
                                'Keybrf_${chefRecipeItemIndex.toString()}',
                              ),
                              isFavourite: chefRecipeItemItem.isFav,
                              recipe: chefRecipeItemItem,
                              onFavTap: () async {
                                FFAppState().updateTrendingRecipesListAtIndex(
                                  chefRecipeItemIndex,
                                  (e) => e..isFav = !e.isFav,
                                );
                                safeSetState(() {});
                                if (chefRecipeItemItem.isFav == true) {
                                  FFAppState().addToFavouritesRecipesList(
                                      chefRecipeItemItem);
                                  safeSetState(() {});
                                } else {
                                  FFAppState().removeFromFavouritesRecipesList(
                                      chefRecipeItemItem);
                                  safeSetState(() {});
                                }
                              },
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

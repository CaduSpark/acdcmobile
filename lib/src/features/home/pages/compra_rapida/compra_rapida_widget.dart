import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/food_category_chip/food_category_chip_widget.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/features/favourites/components/no_favourite_recipe/no_favourite_recipe_widget.dart';
import '/src/features/home/components/trending_recipe_grid_item/trending_recipe_grid_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'compra_rapida_model.dart';
export 'compra_rapida_model.dart';

class CompraRapidaWidget extends StatefulWidget {
  const CompraRapidaWidget({super.key});

  static String routeName = 'CompraRapida';
  static String routePath = '/compraRapida';

  @override
  State<CompraRapidaWidget> createState() => _CompraRapidaWidgetState();
}

class _CompraRapidaWidgetState extends State<CompraRapidaWidget>
    with TickerProviderStateMixin {
  late CompraRapidaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CompraRapidaModel());

    animationsMap.addAll({
      'textOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'homeSearchBarOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'rowOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'gridViewOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });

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
          title: Text(
            FFLocalizations.of(context).getText(
              'v7vkbpz6' /* Favourites */,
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
          ).animateOnPageLoad(animationsMap['textOnPageLoadAnimation']!),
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
                    model: _model.searchBarFavouritesModel,
                    updateCallback: () => safeSetState(() {}),
                    child: HomeSearchBarWidget(
                      hint: 'What do you want to eat?',
                    ),
                  ).animateOnPageLoad(
                      animationsMap['homeSearchBarOnPageLoadAnimation']!),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                  child: Builder(
                    builder: (context) {
                      final categoryItem01 =
                          FFAppState().newCategoryList.toList();

                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: List.generate(categoryItem01.length,
                              (categoryItem01Index) {
                            final categoryItem01Item =
                                categoryItem01[categoryItem01Index];
                            return wrapWithModel(
                              model: _model.categoryChipModels.getModel(
                                categoryItem01Item.name,
                                categoryItem01Index,
                              ),
                              updateCallback: () => safeSetState(() {}),
                              child: FoodCategoryChipWidget(
                                key: Key(
                                  'Keyla4_${categoryItem01Item.name}',
                                ),
                                image: categoryItem01Item.image,
                                label: categoryItem01Item.name,
                                selectedValue: _model.selectedCategory,
                                onTap: () async {
                                  _model.selectedCategory =
                                      valueOrDefault<String>(
                                    categoryItem01Item.name,
                                    'Chinese',
                                  );
                                  safeSetState(() {});
                                },
                              ),
                            );
                          }).divide(SizedBox(width: 10.0)),
                        ),
                      ).animateOnPageLoad(
                          animationsMap['rowOnPageLoadAnimation']!);
                    },
                  ),
                ),
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final favouriteRecipe =
                          FFAppState().FavouritesRecipesList.toList();
                      if (favouriteRecipe.isEmpty) {
                        return NoFavouriteRecipeWidget();
                      }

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
                        itemCount: favouriteRecipe.length,
                        itemBuilder: (context, favouriteRecipeIndex) {
                          final favouriteRecipeItem =
                              favouriteRecipe[favouriteRecipeIndex];
                          return wrapWithModel(
                            model: _model.favouritesGridItemModels.getModel(
                              favouriteRecipeItem.id.toString(),
                              favouriteRecipeIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: TrendingRecipeGridItemWidget(
                              key: Key(
                                'Keyxgi_${favouriteRecipeItem.id.toString()}',
                              ),
                              isFavourite: favouriteRecipeItem.isFav,
                              recipe: favouriteRecipeItem,
                              onFavTap: () async {},
                            ),
                          );
                        },
                      ).animateOnPageLoad(
                          animationsMap['gridViewOnPageLoadAnimation']!);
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

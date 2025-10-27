import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/features/home/components/recommended_recipe_grid_item/recommended_recipe_grid_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'foodii_recommended_page_model.dart';
export 'foodii_recommended_page_model.dart';

class FoodiiRecommendedPageWidget extends StatefulWidget {
  const FoodiiRecommendedPageWidget({super.key});

  static String routeName = 'foodii_recommended_page';
  static String routePath = '/foodiiRecommendedPage';

  @override
  State<FoodiiRecommendedPageWidget> createState() =>
      _FoodiiRecommendedPageWidgetState();
}

class _FoodiiRecommendedPageWidgetState
    extends State<FoodiiRecommendedPageWidget> with TickerProviderStateMixin {
  late FoodiiRecommendedPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodiiRecommendedPageModel());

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
      'iconButtonOnPageLoadAnimation': AnimationInfo(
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
      'gridViewOnPageLoadAnimation': AnimationInfo(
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
          ).animateOnPageLoad(animationsMap['iconButtonOnPageLoadAnimation']!),
          title: Text(
            FFLocalizations.of(context).getText(
              '1uu0jg93' /* Foodii Recommended */,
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
                    model: _model.searchBarFoodiiRecommendedModel,
                    updateCallback: () => safeSetState(() {}),
                    child: HomeSearchBarWidget(
                      hint: 'What do you want to eat?',
                    ),
                  ).animateOnPageLoad(
                      animationsMap['homeSearchBarOnPageLoadAnimation']!),
                ),
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final recommendedRecipe =
                          FFAppState().recommendationRecipiesList.toList();

                      return GridView.builder(
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                          childAspectRatio: 1.0,
                        ),
                        scrollDirection: Axis.vertical,
                        itemCount: recommendedRecipe.length,
                        itemBuilder: (context, recommendedRecipeIndex) {
                          final recommendedRecipeItem =
                              recommendedRecipe[recommendedRecipeIndex];
                          return wrapWithModel(
                            model:
                                _model.recommendedRecipeGridItemModels.getModel(
                              recommendedRecipeItem.id.toString(),
                              recommendedRecipeIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: RecommendedRecipeGridItemWidget(
                              key: Key(
                                'Key3x1_${recommendedRecipeItem.id.toString()}',
                              ),
                              isFavorite: recommendedRecipeItem.isFav,
                              recipeObj: recommendedRecipeItem,
                              onFavTap: () async {
                                FFAppState()
                                    .updateRecommendationRecipiesListAtIndex(
                                  recommendedRecipeIndex,
                                  (e) => e..isFav = !e.isFav,
                                );
                                safeSetState(() {});
                                if (recommendedRecipeItem.isFav == true) {
                                  FFAppState().addToFavouritesRecipesList(
                                      recommendedRecipeItem);
                                  safeSetState(() {});
                                } else {
                                  FFAppState().removeFromFavouritesRecipesList(
                                      recommendedRecipeItem);
                                  safeSetState(() {});
                                }
                              },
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

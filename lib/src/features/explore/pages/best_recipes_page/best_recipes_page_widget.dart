import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/features/explore/components/best_recipe_tile_01/best_recipe_tile01_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'best_recipes_page_model.dart';
export 'best_recipes_page_model.dart';

class BestRecipesPageWidget extends StatefulWidget {
  const BestRecipesPageWidget({super.key});

  static String routeName = 'best_recipes_page';
  static String routePath = '/bestRecipesPage';

  @override
  State<BestRecipesPageWidget> createState() => _BestRecipesPageWidgetState();
}

class _BestRecipesPageWidgetState extends State<BestRecipesPageWidget>
    with TickerProviderStateMixin {
  late BestRecipesPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BestRecipesPageModel());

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
              'nvc6r6xv' /* Best Recipes */,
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
                    model: _model.searchBarBestRecipeModel,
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
                      final bestRecipe01 =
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
                        itemCount: bestRecipe01.length,
                        itemBuilder: (context, bestRecipe01Index) {
                          final bestRecipe01Item =
                              bestRecipe01[bestRecipe01Index];
                          return wrapWithModel(
                            model: _model.bestRecipeTile01Models.getModel(
                              bestRecipe01Item.id.toString(),
                              bestRecipe01Index,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: BestRecipeTile01Widget(
                              key: Key(
                                'Keywwm_${bestRecipe01Item.id.toString()}',
                              ),
                              isFavorite: bestRecipe01Item.isFav,
                              recipe: bestRecipe01Item,
                              onFavTap: () async {
                                FFAppState().updateTrendingRecipesListAtIndex(
                                  bestRecipe01Index,
                                  (e) => e..isFav = !e.isFav,
                                );
                                safeSetState(() {});
                                if (bestRecipe01Item.isFav == true) {
                                  FFAppState().addToFavouritesRecipesList(
                                      bestRecipe01Item);
                                  safeSetState(() {});
                                } else {
                                  FFAppState().removeFromFavouritesRecipesList(
                                      bestRecipe01Item);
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

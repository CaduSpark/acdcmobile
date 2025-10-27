import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/food_category_chip/food_category_chip_widget.dart';
import '/src/app_components/header/header_widget.dart';
import '/src/app_components/home_search_bar/home_search_bar_widget.dart';
import '/src/app_components/spacer/spacer_widget.dart';
import '/src/features/explore/components/best_recipe_tile/best_recipe_tile_widget.dart';
import '/src/features/explore/components/explore_chef_tile/explore_chef_tile_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'explore_page_model.dart';
export 'explore_page_model.dart';

class ExplorePageWidget extends StatefulWidget {
  const ExplorePageWidget({super.key});

  static String routeName = 'explore_page';
  static String routePath = '/explorePage';

  @override
  State<ExplorePageWidget> createState() => _ExplorePageWidgetState();
}

class _ExplorePageWidgetState extends State<ExplorePageWidget>
    with TickerProviderStateMixin {
  late ExplorePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ExplorePageModel());

    animationsMap.addAll({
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
      'rowOnPageLoadAnimation1': AnimationInfo(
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
      'headerOnPageLoadAnimation1': AnimationInfo(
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
      'rowOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 400.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 400.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'headerOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 500.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 500.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'rowOnPageLoadAnimation3': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 600.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, 50.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 600.0.ms,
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
          title: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                'assets/images/LOGO_ACDC.png',
                width: 150.0,
                height: 100.0,
                fit: BoxFit.contain,
              ),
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
                    model: _model.exploreSearchBarModel,
                    updateCallback: () => safeSetState(() {}),
                    child: HomeSearchBarWidget(
                      hint: 'What do you want to eat?',
                    ),
                  ).animateOnPageLoad(
                      animationsMap['homeSearchBarOnPageLoadAnimation']!),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 20.0),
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
                                          'Key0tb_${categoryItem01Item.name}',
                                        ),
                                        image: categoryItem01Item.image,
                                        label: categoryItem01Item.name,
                                        selectedValue:
                                            _model.selectedCategory01,
                                        onTap: () async {
                                          _model.selectedCategory01 =
                                              categoryItem01Item.name;
                                          safeSetState(() {});
                                        },
                                      ),
                                    );
                                  }).divide(SizedBox(width: 10.0)),
                                ),
                              ).animateOnPageLoad(
                                  animationsMap['rowOnPageLoadAnimation1']!);
                            },
                          ),
                        ),
                        wrapWithModel(
                          model: _model.popularChefsHeadingModel,
                          updateCallback: () => safeSetState(() {}),
                          child: HeaderWidget(
                            label: 'Popular Chefs',
                            showVewAll: true,
                            onViewAll: () async {
                              context.pushNamed(
                                AllChefsPageWidget.routeName,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 0),
                                  ),
                                },
                              );
                            },
                          ),
                        ).animateOnPageLoad(
                            animationsMap['headerOnPageLoadAnimation1']!),
                        Builder(
                          builder: (context) {
                            final chefItem = FFAppState()
                                .chefsList
                                .toList()
                                .take(5)
                                .toList();

                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: List.generate(chefItem.length,
                                    (chefItemIndex) {
                                  final chefItemItem = chefItem[chefItemIndex];
                                  return Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 20.0, 0.0, 0.0),
                                    child: wrapWithModel(
                                      model:
                                          _model.chefTileExploreModels.getModel(
                                        chefItemIndex.toString(),
                                        chefItemIndex,
                                      ),
                                      updateCallback: () => safeSetState(() {}),
                                      child: ExploreChefTileWidget(
                                        key: Key(
                                          'Keyld6_${chefItemIndex.toString()}',
                                        ),
                                        chef: chefItemItem,
                                      ),
                                    ),
                                  );
                                }).divide(SizedBox(width: 15.0)),
                              ),
                            ).animateOnPageLoad(
                                animationsMap['rowOnPageLoadAnimation2']!);
                          },
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 20.0),
                          child: wrapWithModel(
                            model: _model.bestRecipesHeadingModel,
                            updateCallback: () => safeSetState(() {}),
                            child: HeaderWidget(
                              label: 'Best Recipes',
                              showVewAll: true,
                              onViewAll: () async {
                                context.pushNamed(
                                  BestRecipesPageWidget.routeName,
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );
                              },
                            ),
                          ).animateOnPageLoad(
                              animationsMap['headerOnPageLoadAnimation2']!),
                        ),
                        Builder(
                          builder: (context) {
                            final bestRecipe = FFAppState()
                                .trendingRecipesList
                                .toList()
                                .take(4)
                                .toList();

                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: List.generate(bestRecipe.length,
                                    (bestRecipeIndex) {
                                  final bestRecipeItem =
                                      bestRecipe[bestRecipeIndex];
                                  return wrapWithModel(
                                    model: _model.bestRecipeTileWidgetModels
                                        .getModel(
                                      bestRecipeItem.id.toString(),
                                      bestRecipeIndex,
                                    ),
                                    updateCallback: () => safeSetState(() {}),
                                    child: BestRecipeTileWidget(
                                      key: Key(
                                        'Keynfn_${bestRecipeItem.id.toString()}',
                                      ),
                                      recipe: bestRecipeItem,
                                      isFavorite: bestRecipeItem.isFav,
                                      onFavTap: () async {
                                        FFAppState()
                                            .updateTrendingRecipesListAtIndex(
                                          bestRecipeIndex,
                                          (e) => e..isFav = !e.isFav,
                                        );
                                        safeSetState(() {});
                                        if (bestRecipeItem.isFav == true) {
                                          FFAppState()
                                              .addToFavouritesRecipesList(
                                                  bestRecipeItem);
                                          safeSetState(() {});
                                        } else {
                                          FFAppState()
                                              .removeFromFavouritesRecipesList(
                                                  bestRecipeItem);
                                          safeSetState(() {});
                                        }
                                      },
                                    ),
                                  );
                                }).divide(SizedBox(width: 15.0)),
                              ),
                            ).animateOnPageLoad(
                                animationsMap['rowOnPageLoadAnimation3']!);
                          },
                        ),
                        wrapWithModel(
                          model: _model.spacerModel,
                          updateCallback: () => safeSetState(() {}),
                          child: SpacerWidget(
                            height: 50.0,
                            width: double.infinity,
                          ),
                        ),
                      ],
                    ),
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

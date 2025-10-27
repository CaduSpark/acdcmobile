import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/header/header_widget.dart';
import '/src/features/explore/components/chef_food_category_chip/chef_food_category_chip_widget.dart';
import '/src/features/explore/components/chef_info/chef_info_widget.dart';
import '/src/features/explore/components/chef_recipe_tile/chef_recipe_tile_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'chef_details_page_model.dart';
export 'chef_details_page_model.dart';

class ChefDetailsPageWidget extends StatefulWidget {
  const ChefDetailsPageWidget({
    super.key,
    required this.chefObj,
  });

  final ChefStruct? chefObj;

  static String routeName = 'chef_details_page';
  static String routePath = '/chefDetailsPage';

  @override
  State<ChefDetailsPageWidget> createState() => _ChefDetailsPageWidgetState();
}

class _ChefDetailsPageWidgetState extends State<ChefDetailsPageWidget>
    with TickerProviderStateMixin {
  late ChefDetailsPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChefDetailsPageModel());

    animationsMap.addAll({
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
      'chefInfoOnPageLoadAnimation': AnimationInfo(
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
      'conditionalBuilderOnPageLoadAnimation': AnimationInfo(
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
      'rowOnPageLoadAnimation2': AnimationInfo(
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
              'f9p251uv' /*   */,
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
            padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                wrapWithModel(
                  model: _model.chefInfoWidgetModel,
                  updateCallback: () => safeSetState(() {}),
                  child: ChefInfoWidget(
                    chefObj: widget.chefObj!,
                  ),
                ).animateOnPageLoad(
                    animationsMap['chefInfoOnPageLoadAnimation']!),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 30.0, 0.0, 10.0),
                          child: Builder(
                            builder: (context) {
                              final categoryItem02 =
                                  FFAppState().newCategoryList.toList();

                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: List.generate(categoryItem02.length,
                                      (categoryItem02Index) {
                                    final categoryItem02Item =
                                        categoryItem02[categoryItem02Index];
                                    return wrapWithModel(
                                      model: _model.chefFoodCategoryModels
                                          .getModel(
                                        categoryItem02Index.toString(),
                                        categoryItem02Index,
                                      ),
                                      updateCallback: () => safeSetState(() {}),
                                      child: ChefFoodCategoryChipWidget(
                                        key: Key(
                                          'Keyzgi_${categoryItem02Index.toString()}',
                                        ),
                                        image: valueOrDefault<String>(
                                          categoryItem02Item.image,
                                          'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/cookio-pu69oi/assets/hlro2g6ym4uq/chinese.png',
                                        ),
                                        label: valueOrDefault<String>(
                                          categoryItem02Item.name,
                                          'Chinese',
                                        ),
                                      ),
                                    );
                                  }).divide(SizedBox(width: 10.0)),
                                ),
                              ).animateOnPageLoad(
                                  animationsMap['rowOnPageLoadAnimation1']!);
                            },
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 0.0, 0.0),
                              child: wrapWithModel(
                                model: _model.chefDescriptionHeadingModel,
                                updateCallback: () => safeSetState(() {}),
                                child: HeaderWidget(
                                  label: 'Description',
                                  showVewAll: true,
                                  viewAllLabel: valueOrDefault<String>(
                                    _model.showDescription
                                        ? 'Read Less'
                                        : 'Read More',
                                    'Read More',
                                  ),
                                  onViewAll: () async {
                                    _model.showDescription =
                                        !_model.showDescription;
                                    safeSetState(() {});
                                  },
                                ),
                              ).animateOnPageLoad(
                                  animationsMap['headerOnPageLoadAnimation1']!),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 15.0, 0.0, 0.0),
                              child: Builder(
                                builder: (context) {
                                  if (_model.showDescription) {
                                    return Text(
                                      valueOrDefault<String>(
                                        widget.chefObj?.decription,
                                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
                                      ),
                                      textAlign: TextAlign.start,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    );
                                  } else {
                                    return Text(
                                      valueOrDefault<String>(
                                        widget.chefObj?.decription,
                                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
                                      ),
                                      textAlign: TextAlign.start,
                                      maxLines: 3,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    );
                                  }
                                },
                              ).animateOnPageLoad(animationsMap[
                                  'conditionalBuilderOnPageLoadAnimation']!),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 0.0, 15.0),
                              child: wrapWithModel(
                                model: _model.chefRecipesHeadingModel,
                                updateCallback: () => safeSetState(() {}),
                                child: HeaderWidget(
                                  label: 'Recipes',
                                  showVewAll: true,
                                  onViewAll: () async {
                                    context.pushNamed(
                                        ChefAllRecipesPageWidget.routeName);
                                  },
                                ),
                              ).animateOnPageLoad(
                                  animationsMap['headerOnPageLoadAnimation2']!),
                            ),
                            Builder(
                              builder: (context) {
                                final chefRecipe = FFAppState()
                                    .trendingRecipesList
                                    .toList()
                                    .take(4)
                                    .toList();

                                return SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: List.generate(chefRecipe.length,
                                        (chefRecipeIndex) {
                                      final chefRecipeItem =
                                          chefRecipe[chefRecipeIndex];
                                      return wrapWithModel(
                                        model: _model.chefRecipeTileWidgetModels
                                            .getModel(
                                          chefRecipeIndex.toString(),
                                          chefRecipeIndex,
                                        ),
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: ChefRecipeTileWidget(
                                          key: Key(
                                            'Keyyss_${chefRecipeIndex.toString()}',
                                          ),
                                          isFavourite: chefRecipeItem.isFav,
                                          recipe: chefRecipeItem,
                                          onFavTap: () async {
                                            FFAppState()
                                                .updateTrendingRecipesListAtIndex(
                                              chefRecipeIndex,
                                              (e) => e..isFav = !e.isFav,
                                            );
                                            safeSetState(() {});
                                            if (chefRecipeItem.isFav == true) {
                                              FFAppState()
                                                  .addToFavouritesRecipesList(
                                                      chefRecipeItem);
                                              safeSetState(() {});
                                            } else {
                                              FFAppState()
                                                  .removeFromFavouritesRecipesList(
                                                      chefRecipeItem);
                                              safeSetState(() {});
                                            }
                                          },
                                        ),
                                      );
                                    }).divide(SizedBox(width: 15.0)),
                                  ),
                                ).animateOnPageLoad(
                                    animationsMap['rowOnPageLoadAnimation2']!);
                              },
                            ),
                          ],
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

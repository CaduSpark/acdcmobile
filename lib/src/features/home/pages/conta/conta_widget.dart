import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/features/profile/components/profile_tile/profile_tile_widget.dart';
import '/src/features/profile/components/user_info_widget/user_info_widget_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'conta_model.dart';
export 'conta_model.dart';

class ContaWidget extends StatefulWidget {
  const ContaWidget({super.key});

  static String routeName = 'Conta';
  static String routePath = '/conta';

  @override
  State<ContaWidget> createState() => _ContaWidgetState();
}

class _ContaWidgetState extends State<ContaWidget>
    with TickerProviderStateMixin {
  late ContaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ContaModel());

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
      'userInfoWidgetOnPageLoadAnimation': AnimationInfo(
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
      'dividerOnPageLoadAnimation': AnimationInfo(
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
      'profileTileOnPageLoadAnimation1': AnimationInfo(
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
      'profileTileOnPageLoadAnimation2': AnimationInfo(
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
      'profileTileOnPageLoadAnimation3': AnimationInfo(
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
      'profileTileOnPageLoadAnimation4': AnimationInfo(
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
      'profileTileOnPageLoadAnimation5': AnimationInfo(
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
              '59pqcggj' /* Profile */,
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
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                child: wrapWithModel(
                  model: _model.userInfoModel,
                  updateCallback: () => safeSetState(() {}),
                  child: UserInfoWidgetWidget(
                    onEditTap: () async {
                      context.pushNamed(EditProfilePageWidget.routeName);
                    },
                  ),
                ).animateOnPageLoad(
                    animationsMap['userInfoWidgetOnPageLoadAnimation']!),
              ),
              Divider(
                thickness: 4.0,
                color: FlutterFlowTheme.of(context).info02,
              ).animateOnPageLoad(animationsMap['dividerOnPageLoadAnimation']!),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      wrapWithModel(
                        model: _model.languageModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ProfileTileWidget(
                          icon: Icon(
                            Icons.language_sharp,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 24.0,
                          ),
                          label: 'Language',
                          onTap: () async {
                            context.pushNamed(LanguagePageWidget.routeName);
                          },
                        ),
                      ).animateOnPageLoad(
                          animationsMap['profileTileOnPageLoadAnimation1']!),
                      wrapWithModel(
                        model: _model.privacyPolicyModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ProfileTileWidget(
                          icon: Icon(
                            Icons.policy,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 24.0,
                          ),
                          label: 'Privacy Policy',
                          onTap: () async {
                            context.pushNamed(
                              ProfileDummyPageWidget.routeName,
                              queryParameters: {
                                'title': serializeParam(
                                  'Privacy Policy',
                                  ParamType.String,
                                ),
                              }.withoutNulls,
                            );
                          },
                        ),
                      ).animateOnPageLoad(
                          animationsMap['profileTileOnPageLoadAnimation2']!),
                      wrapWithModel(
                        model: _model.termsAndConditionsModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ProfileTileWidget(
                          icon: Icon(
                            Icons.gavel_rounded,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 24.0,
                          ),
                          label: 'Terms & Conditions',
                          onTap: () async {
                            context.pushNamed(
                              ProfileDummyPageWidget.routeName,
                              queryParameters: {
                                'title': serializeParam(
                                  'Terms & Conditions',
                                  ParamType.String,
                                ),
                              }.withoutNulls,
                            );
                          },
                        ),
                      ).animateOnPageLoad(
                          animationsMap['profileTileOnPageLoadAnimation3']!),
                      wrapWithModel(
                        model: _model.helpModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ProfileTileWidget(
                          icon: Icon(
                            Icons.help,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 24.0,
                          ),
                          label: 'Help',
                          onTap: () async {
                            context.pushNamed(HelpPageWidget.routeName);
                          },
                        ),
                      ).animateOnPageLoad(
                          animationsMap['profileTileOnPageLoadAnimation4']!),
                      wrapWithModel(
                        model: _model.logoutModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ProfileTileWidget(
                          icon: Icon(
                            Icons.logout,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 24.0,
                          ),
                          label: 'Logout',
                          onTap: () async {
                            context.goNamed(
                              LoginPageWidget.routeName,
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
                          animationsMap['profileTileOnPageLoadAnimation5']!),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

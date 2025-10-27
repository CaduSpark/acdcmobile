import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'recipe_header_model.dart';
export 'recipe_header_model.dart';

class RecipeHeaderWidget extends StatefulWidget {
  const RecipeHeaderWidget({
    super.key,
    String? label,
    bool? showVewAll,
    this.onViewAll,
    String? viewAllLabel,
  })  : this.label = label ?? 'Label',
        this.showVewAll = showVewAll ?? false,
        this.viewAllLabel = viewAllLabel ?? 'View All';

  final String label;
  final bool showVewAll;
  final Future Function()? onViewAll;
  final String viewAllLabel;

  @override
  State<RecipeHeaderWidget> createState() => _RecipeHeaderWidgetState();
}

class _RecipeHeaderWidgetState extends State<RecipeHeaderWidget> {
  late RecipeHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RecipeHeaderModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          FFLocalizations.of(context).getText(
            'ou4h2qsa' /* Informações */,
          ),
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                font: GoogleFonts.poppins(
                  fontWeight: FontWeight.normal,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).descriptionColor01,
                fontSize: 18.0,
                letterSpacing: 0.0,
                fontWeight: FontWeight.normal,
                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
        ),
        Builder(
          builder: (context) {
            if (widget.showVewAll == true) {
              return InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  await widget.onViewAll?.call();
                },
                child: Text(
                  valueOrDefault<String>(
                    widget.viewAllLabel,
                    'View All',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.poppins(
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primary,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              );
            } else {
              return Container(
                decoration: BoxDecoration(),
              );
            }
          },
        ),
      ],
    );
  }
}

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'food_category_chip_model.dart';
export 'food_category_chip_model.dart';

class FoodCategoryChipWidget extends StatefulWidget {
  const FoodCategoryChipWidget({
    super.key,
    String? image,
    String? label,
    String? selectedValue,
    required this.onTap,
  })  : this.image = image ??
            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/cookio-pu69oi/assets/hlro2g6ym4uq/chinese.png',
        this.label = label ?? 'Chinese',
        this.selectedValue = selectedValue ?? 'Chinese';

  final String image;
  final String label;
  final String selectedValue;
  final Future Function()? onTap;

  @override
  State<FoodCategoryChipWidget> createState() => _FoodCategoryChipWidgetState();
}

class _FoodCategoryChipWidgetState extends State<FoodCategoryChipWidget> {
  late FoodCategoryChipModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodCategoryChipModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onTap?.call();
      },
      child: Container(
        height: 40.0,
        decoration: BoxDecoration(
          color: widget.selectedValue == widget.label
              ? Color(0x1AF77630)
              : Color(0x00000000),
          borderRadius: BorderRadius.circular(50.0),
          border: Border.all(
            color: widget.selectedValue == widget.label
                ? FlutterFlowTheme.of(context).primary
                : FlutterFlowTheme.of(context).dividerColor,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                'assets/images/capacitor.png',
                width: 24.0,
                height: 24.0,
                fit: BoxFit.cover,
              ),
            ),
            Text(
              FFLocalizations.of(context).getText(
                'm28nl5nk' /* Componentes */,
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: widget.selectedValue == widget.label
                        ? FlutterFlowTheme.of(context).primary
                        : FlutterFlowTheme.of(context).primaryText,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
          ]
              .divide(SizedBox(width: 15.0))
              .addToStart(SizedBox(width: 15.0))
              .addToEnd(SizedBox(width: 15.0)),
        ),
      ),
    );
  }
}

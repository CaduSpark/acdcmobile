import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'custom_button01_model.dart';
export 'custom_button01_model.dart';

class CustomButton01Widget extends StatefulWidget {
  const CustomButton01Widget({
    super.key,
    String? label,
    required this.onTap,
    double? borderRadius,
    String? selectedValue,
  })  : this.label = label ?? 'Button',
        this.borderRadius = borderRadius ?? 8.0,
        this.selectedValue = selectedValue ?? 'Easy';

  final String label;
  final Future Function()? onTap;
  final double borderRadius;
  final String selectedValue;

  @override
  State<CustomButton01Widget> createState() => _CustomButton01WidgetState();
}

class _CustomButton01WidgetState extends State<CustomButton01Widget> {
  late CustomButton01Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomButton01Model());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FFButtonWidget(
      onPressed: () async {
        await widget.onTap?.call();
      },
      text: valueOrDefault<String>(
        widget.label,
        'Button',
      ),
      options: FFButtonOptions(
        width: double.infinity,
        height: 48.0,
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
        iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
        color: valueOrDefault<Color>(
          widget.selectedValue == widget.label
              ? FlutterFlowTheme.of(context).primary
              : Color(0x00F77630),
          FlutterFlowTheme.of(context).primary,
        ),
        textStyle: FlutterFlowTheme.of(context).titleSmall.override(
              font: GoogleFonts.poppins(
                fontWeight: FontWeight.normal,
                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
              ),
              color: valueOrDefault<Color>(
                widget.selectedValue == widget.label
                    ? FlutterFlowTheme.of(context).info
                    : FlutterFlowTheme.of(context).descriptionColor01,
                FlutterFlowTheme.of(context).info,
              ),
              fontSize: 14.0,
              letterSpacing: 0.0,
              fontWeight: FontWeight.normal,
              fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
            ),
        elevation: 0.0,
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget.borderRadius,
          8.0,
        )),
      ),
    );
  }
}

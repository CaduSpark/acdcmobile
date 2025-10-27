import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'form_field_model.dart';
export 'form_field_model.dart';

class FormFieldWidget extends StatefulWidget {
  const FormFieldWidget({
    super.key,
    bool? isPassword,
    required this.hint,
    int? maxLines,
    bool? readOnly,
    String? initialValue,
    this.leadingIcon,
    this.suffixIcon,
    this.onChange,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    double? borderRadius,
    bool? isFilled,
  })  : this.isPassword = isPassword ?? false,
        this.maxLines = maxLines ?? 1,
        this.readOnly = readOnly ?? false,
        this.initialValue = initialValue ?? ' ',
        this.borderRadius = borderRadius ?? 12.0,
        this.isFilled = isFilled ?? true;

  final bool isPassword;
  final String? hint;
  final int maxLines;
  final bool readOnly;
  final String initialValue;
  final Widget? leadingIcon;
  final Widget? suffixIcon;
  final Future Function()? onChange;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final double borderRadius;
  final bool isFilled;

  @override
  State<FormFieldWidget> createState() => _FormFieldWidgetState();
}

class _FormFieldWidgetState extends State<FormFieldWidget> {
  late FormFieldModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FormFieldModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    _model.textFieldFocusNode!.addListener(() => safeSetState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
      child: TextFormField(
        controller: _model.textController,
        focusNode: _model.textFieldFocusNode,
        onChanged: (_) => EasyDebounce.debounce(
          '_model.textController',
          Duration(milliseconds: 2000),
          () async {
            await widget.onChange?.call();
          },
        ),
        autofocus: false,
        readOnly: widget.readOnly,
        obscureText: false,
        decoration: InputDecoration(
          labelStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                font: GoogleFonts.poppins(
                  fontWeight:
                      FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).primaryText,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
          hintText: FFLocalizations.of(context).getText(
            'd3uc67if' /* Procure aqui! */,
          ),
          hintStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                font: GoogleFonts.poppins(
                  fontWeight:
                      FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).primaryText,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: valueOrDefault<Color>(
                widget.borderColor,
                FlutterFlowTheme.of(context).secondaryBackground,
              ),
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              widget.borderRadius,
              0.0,
            )),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: valueOrDefault<Color>(
                widget.focusedBorderColor,
                FlutterFlowTheme.of(context).primary,
              ),
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              widget.borderRadius,
              0.0,
            )),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: valueOrDefault<Color>(
                widget.errorBorderColor,
                FlutterFlowTheme.of(context).error,
              ),
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              widget.borderRadius,
              0.0,
            )),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: valueOrDefault<Color>(
                widget.errorBorderColor,
                FlutterFlowTheme.of(context).error,
              ),
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              widget.borderRadius,
              0.0,
            )),
          ),
          filled: widget.isFilled,
          fillColor: valueOrDefault<Color>(
            widget.fillColor,
            FlutterFlowTheme.of(context).primaryText,
          ),
          contentPadding: EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 0.0),
          hoverColor: widget.fillColor,
          prefixIcon: widget.leadingIcon,
          suffixIcon: widget.suffixIcon,
        ),
        style: FlutterFlowTheme.of(context).bodyMedium.override(
              font: GoogleFonts.poppins(
                fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
              ),
              color: FlutterFlowTheme.of(context).primaryText,
              letterSpacing: 0.0,
              fontWeight: FlutterFlowTheme.of(context).bodyMedium.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
            ),
        maxLines: widget.maxLines,
        validator: _model.textControllerValidator.asValidator(context),
      ),
    );
  }
}

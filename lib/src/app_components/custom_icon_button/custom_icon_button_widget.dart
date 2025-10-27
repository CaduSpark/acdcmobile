import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'custom_icon_button_model.dart';
export 'custom_icon_button_model.dart';

class CustomIconButtonWidget extends StatefulWidget {
  const CustomIconButtonWidget({
    super.key,
    required this.icon,
    double? buttonSize,
    this.fillColor,
    this.borderColor,
    this.onTap,
  }) : this.buttonSize = buttonSize ?? 40.0;

  final Widget? icon;
  final double buttonSize;
  final Color? fillColor;
  final Color? borderColor;
  final Future Function()? onTap;

  @override
  State<CustomIconButtonWidget> createState() => _CustomIconButtonWidgetState();
}

class _CustomIconButtonWidgetState extends State<CustomIconButtonWidget> {
  late CustomIconButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomIconButtonModel());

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
        width: widget.buttonSize,
        height: widget.buttonSize,
        decoration: BoxDecoration(
          color: widget.fillColor,
          shape: BoxShape.circle,
          border: Border.all(
            color: valueOrDefault<Color>(
              widget.borderColor,
              FlutterFlowTheme.of(context).grey,
            ),
            width: widget.fillColor != null ? 0.0 : 0.8,
          ),
        ),
        child: widget.icon!,
      ),
    );
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'spacer_model.dart';
export 'spacer_model.dart';

class SpacerWidget extends StatefulWidget {
  const SpacerWidget({
    super.key,
    double? height,
    double? width,
  })  : this.height = height ?? 20.0,
        this.width = width ?? 300.0;

  final double height;
  final double width;

  @override
  State<SpacerWidget> createState() => _SpacerWidgetState();
}

class _SpacerWidgetState extends State<SpacerWidget> {
  late SpacerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SpacerModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(),
    );
  }
}

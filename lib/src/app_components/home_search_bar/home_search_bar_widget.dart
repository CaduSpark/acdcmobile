import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/form_field/form_field_widget.dart';
import 'package:flutter/material.dart';
import 'home_search_bar_model.dart';
export 'home_search_bar_model.dart';

class HomeSearchBarWidget extends StatefulWidget {
  const HomeSearchBarWidget({
    super.key,
    required this.hint,
  });

  final String? hint;

  @override
  State<HomeSearchBarWidget> createState() => _HomeSearchBarWidgetState();
}

class _HomeSearchBarWidgetState extends State<HomeSearchBarWidget> {
  late HomeSearchBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeSearchBarModel());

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
      height: 40.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).info02,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: wrapWithModel(
              model: _model.inputFieldModel,
              updateCallback: () => safeSetState(() {}),
              updateOnChange: true,
              child: FormFieldWidget(
                isPassword: false,
                hint: widget.hint!,
                readOnly: false,
                leadingIcon: Icon(
                  Icons.search_rounded,
                  color: Colors.black,
                ),
                suffixIcon: null,
                fillColor: FlutterFlowTheme.of(context).primaryText,
                borderColor: FlutterFlowTheme.of(context).info02,
                focusedBorderColor: FlutterFlowTheme.of(context).info02,
                errorBorderColor: FlutterFlowTheme.of(context).info02,
                isFilled: false,
                onChange: () async {},
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 5.0, 0.0),
            child: FlutterFlowIconButton(
              borderRadius: 8.0,
              buttonSize: 40.0,
              fillColor: FlutterFlowTheme.of(context).info02,
              icon: Icon(
                Icons.close,
                color: FlutterFlowTheme.of(context).primaryText,
                size: 24.0,
              ),
              onPressed: () async {
                safeSetState(() {
                  _model.inputFieldModel.textController?.clear();
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}

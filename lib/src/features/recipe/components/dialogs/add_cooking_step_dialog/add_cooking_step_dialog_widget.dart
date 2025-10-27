import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/custom_button/custom_button_widget.dart';
import '/src/app_components/custom_button_outlined/custom_button_outlined_widget.dart';
import '/src/features/recipe/components/text_input_field/text_input_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'add_cooking_step_dialog_model.dart';
export 'add_cooking_step_dialog_model.dart';

class AddCookingStepDialogWidget extends StatefulWidget {
  const AddCookingStepDialogWidget({
    super.key,
    required this.updatePageState,
  });

  final Future Function(RecipeStepStruct cookingStep)? updatePageState;

  @override
  State<AddCookingStepDialogWidget> createState() =>
      _AddCookingStepDialogWidgetState();
}

class _AddCookingStepDialogWidgetState
    extends State<AddCookingStepDialogWidget> {
  late AddCookingStepDialogModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddCookingStepDialogModel());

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
      padding: EdgeInsets.all(15.0),
      child: SafeArea(
        child: Container(
          width: double.infinity,
          height: MediaQuery.sizeOf(context).height * 0.65,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(18.0),
          ),
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                        child: Text(
                          FFLocalizations.of(context).getText(
                            '28vinp06' /* Add Cooking Step */,
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 20.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                        child: wrapWithModel(
                          model: _model.stepTitleInputModel,
                          updateCallback: () => safeSetState(() {}),
                          child: TextInputFieldWidget(
                            label: 'Step Title',
                            hint: 'Enter step title e.g.  Step 1',
                            onChange: () async {},
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                        child: wrapWithModel(
                          model: _model.stepDetailsInputModel,
                          updateCallback: () => safeSetState(() {}),
                          child: TextInputFieldWidget(
                            label: 'Step Details',
                            hint: 'Enter cooking step detials',
                            maxLines: 8,
                            minLines: 6,
                            onChange: () async {},
                          ),
                        ),
                      ),
                    ].divide(SizedBox(height: 10.0)),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: wrapWithModel(
                        model: _model.cancelButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: CustomButtonOutlinedWidget(
                          label: 'Cancel',
                          onTap: () async {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      child: wrapWithModel(
                        model: _model.addButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: CustomButtonWidget(),
                      ),
                    ),
                  ].divide(SizedBox(width: 15.0)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/form_field/form_field_widget.dart';
import 'home_search_bar_widget.dart' show HomeSearchBarWidget;
import 'package:flutter/material.dart';

class HomeSearchBarModel extends FlutterFlowModel<HomeSearchBarWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for inputField.
  late FormFieldModel inputFieldModel;

  @override
  void initState(BuildContext context) {
    inputFieldModel = createModel(context, () => FormFieldModel());
  }

  @override
  void dispose() {
    inputFieldModel.dispose();
  }
}

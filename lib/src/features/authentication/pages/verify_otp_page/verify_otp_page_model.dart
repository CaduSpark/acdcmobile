import '/flutter_flow/flutter_flow_util.dart';
import '/src/app_components/custom_button/custom_button_widget.dart';
import '/src/app_components/spacer/spacer_widget.dart';
import 'verify_otp_page_widget.dart' show VerifyOtpPageWidget;
import 'package:flutter/material.dart';

class VerifyOtpPageModel extends FlutterFlowModel<VerifyOtpPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for spacer component.
  late SpacerModel spacerModel1;
  // State field(s) for OTPPinCode widget.
  TextEditingController? oTPPinCode;
  FocusNode? oTPPinCodeFocusNode;
  String? Function(BuildContext, String?)? oTPPinCodeValidator;
  // Model for VerifyButton.
  late CustomButtonModel verifyButtonModel;
  // Model for spacer component.
  late SpacerModel spacerModel2;

  @override
  void initState(BuildContext context) {
    spacerModel1 = createModel(context, () => SpacerModel());
    oTPPinCode = TextEditingController();
    verifyButtonModel = createModel(context, () => CustomButtonModel());
    spacerModel2 = createModel(context, () => SpacerModel());
  }

  @override
  void dispose() {
    spacerModel1.dispose();
    oTPPinCodeFocusNode?.dispose();
    oTPPinCode?.dispose();

    verifyButtonModel.dispose();
    spacerModel2.dispose();
  }
}

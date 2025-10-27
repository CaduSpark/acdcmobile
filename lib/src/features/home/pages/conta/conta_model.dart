import '/flutter_flow/flutter_flow_util.dart';
import '/src/features/profile/components/profile_tile/profile_tile_widget.dart';
import '/src/features/profile/components/user_info_widget/user_info_widget_widget.dart';
import '/index.dart';
import 'conta_widget.dart' show ContaWidget;
import 'package:flutter/material.dart';

class ContaModel extends FlutterFlowModel<ContaWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for UserInfo.
  late UserInfoWidgetModel userInfoModel;
  // Model for Language.
  late ProfileTileModel languageModel;
  // Model for PrivacyPolicy.
  late ProfileTileModel privacyPolicyModel;
  // Model for TermsAndConditions.
  late ProfileTileModel termsAndConditionsModel;
  // Model for Help.
  late ProfileTileModel helpModel;
  // Model for Logout.
  late ProfileTileModel logoutModel;

  @override
  void initState(BuildContext context) {
    userInfoModel = createModel(context, () => UserInfoWidgetModel());
    languageModel = createModel(context, () => ProfileTileModel());
    privacyPolicyModel = createModel(context, () => ProfileTileModel());
    termsAndConditionsModel = createModel(context, () => ProfileTileModel());
    helpModel = createModel(context, () => ProfileTileModel());
    logoutModel = createModel(context, () => ProfileTileModel());
  }

  @override
  void dispose() {
    userInfoModel.dispose();
    languageModel.dispose();
    privacyPolicyModel.dispose();
    termsAndConditionsModel.dispose();
    helpModel.dispose();
    logoutModel.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/src/features/notifications/components/notification_tile/notification_tile_widget.dart';
import 'notifications_page_widget.dart' show NotificationsPageWidget;
import 'package:flutter/material.dart';

class NotificationsPageModel extends FlutterFlowModel<NotificationsPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for notification_tile dynamic component.
  late FlutterFlowDynamicModels<NotificationTileModel> notificationTileModels;

  @override
  void initState(BuildContext context) {
    notificationTileModels =
        FlutterFlowDynamicModels(() => NotificationTileModel());
  }

  @override
  void dispose() {
    notificationTileModels.dispose();
  }
}

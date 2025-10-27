// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class NotificationIconWidget extends StatefulWidget {
  const NotificationIconWidget(
      {super.key, this.width, this.height, required this.notificationType});

  final double? width;
  final double? height;
  final String notificationType;
  @override
  State<NotificationIconWidget> createState() => _NotificationIconWidgetState();
}

class _NotificationIconWidgetState extends State<NotificationIconWidget> {
  @override
  Widget build(BuildContext context) {
    return widget.notificationType == "New Follower"
        ? Icon(Icons.person_add, size: 20)
        : widget.notificationType == "Bookmarked"
            ? Icon(Icons.bookmark_border, size: 20)
            : widget.notificationType == "Liked"
                ? Icon(Icons.favorite_border, size: 20)
                : widget.notificationType == "New Review"
                    ? Icon(Icons.insert_comment, size: 20)
                    : Icon(Icons.thumb_up, size: 20);
  }
}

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

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PopupMenu extends StatefulWidget {
  const PopupMenu({
    Key? key,
    this.width,
    this.height,
    this.backGroundColor,
    this.menuElevation,
    this.menuFontSize,
    this.menuFontColor,
    this.onSelected,
    required this.values,
    required this.icon,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Color? backGroundColor;
  final double? menuElevation;
  final double? menuFontSize;
  final Color? menuFontColor;
  final Future<dynamic> Function(String val)? onSelected;
  final List<String> values;
  final Widget icon;

  @override
  _PopupMenuState createState() => _PopupMenuState();
}

class _PopupMenuState extends State<PopupMenu> {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
        elevation: widget.menuElevation,
        color: widget.backGroundColor,
        icon: faIcon2Icon(widget.icon),
        onSelected: (value) async {
          // setState(() => FFAppState().SelectedMenu = value);
          widget.onSelected?.call(value);
        },
        itemBuilder: (context) {
          return widget.values.mapIndexed((int index, String value) {
            return PopupMenuItem(
                value: value,
                child: Text(value,
                    style: TextStyle(
                        color: widget.menuFontColor ??
                            FlutterFlowTheme.of(context).primaryText,
                        fontSize: widget.menuFontSize)));
          }).toList();
        });
  }
}

Widget faIcon2Icon(Widget icon) {
  if (icon is FaIcon) {
    Icon newIcon = Icon(icon.icon, size: icon.size, color: icon.color);
    return newIcon;
  } else {
    return icon;
  }
}

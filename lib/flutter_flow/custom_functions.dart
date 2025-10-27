import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

String? newCustomFunction(double followers) {
  if (followers == null || followers is! double) return '';

  double number = followers.toDouble();

  if (number >= 1e9) {
    return '${(number / 1e9).toStringAsFixed(1)} B';
  } else if (number >= 1e6) {
    return '${(number / 1e6).toStringAsFixed(1)} M';
  } else if (number >= 1e3) {
    return '${(number / 1e3).toStringAsFixed(1)} K';
  } else {
    return number.toStringAsFixed(0);
  }
}

int newCustomFunction2(int listLength) {
  return (listLength - 1);
}

// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationStruct extends BaseStruct {
  NotificationStruct({
    String? type,
    DateTime? date,
    String? title,
    String? subtitle,
    bool? isNew,
  })  : _type = type,
        _date = date,
        _title = title,
        _subtitle = subtitle,
        _isNew = isNew;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;

  bool hasDate() => _date != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "subtitle" field.
  String? _subtitle;
  String get subtitle => _subtitle ?? '';
  set subtitle(String? val) => _subtitle = val;

  bool hasSubtitle() => _subtitle != null;

  // "isNew" field.
  bool? _isNew;
  bool get isNew => _isNew ?? false;
  set isNew(bool? val) => _isNew = val;

  bool hasIsNew() => _isNew != null;

  static NotificationStruct fromMap(Map<String, dynamic> data) =>
      NotificationStruct(
        type: data['type'] as String?,
        date: data['date'] as DateTime?,
        title: data['title'] as String?,
        subtitle: data['subtitle'] as String?,
        isNew: data['isNew'] as bool?,
      );

  static NotificationStruct? maybeFromMap(dynamic data) => data is Map
      ? NotificationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'type': _type,
        'date': _date,
        'title': _title,
        'subtitle': _subtitle,
        'isNew': _isNew,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'type': serializeParam(
          _type,
          ParamType.String,
        ),
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'subtitle': serializeParam(
          _subtitle,
          ParamType.String,
        ),
        'isNew': serializeParam(
          _isNew,
          ParamType.bool,
        ),
      }.withoutNulls;

  static NotificationStruct fromSerializableMap(Map<String, dynamic> data) =>
      NotificationStruct(
        type: deserializeParam(
          data['type'],
          ParamType.String,
          false,
        ),
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        subtitle: deserializeParam(
          data['subtitle'],
          ParamType.String,
          false,
        ),
        isNew: deserializeParam(
          data['isNew'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'NotificationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is NotificationStruct &&
        type == other.type &&
        date == other.date &&
        title == other.title &&
        subtitle == other.subtitle &&
        isNew == other.isNew;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([type, date, title, subtitle, isNew]);
}

NotificationStruct createNotificationStruct({
  String? type,
  DateTime? date,
  String? title,
  String? subtitle,
  bool? isNew,
}) =>
    NotificationStruct(
      type: type,
      date: date,
      title: title,
      subtitle: subtitle,
      isNew: isNew,
    );

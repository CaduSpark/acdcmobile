// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RecipeIngredientStruct extends BaseStruct {
  RecipeIngredientStruct({
    String? title,
    String? quantity,
  })  : _title = title,
        _quantity = quantity;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "quantity" field.
  String? _quantity;
  String get quantity => _quantity ?? '';
  set quantity(String? val) => _quantity = val;

  bool hasQuantity() => _quantity != null;

  static RecipeIngredientStruct fromMap(Map<String, dynamic> data) =>
      RecipeIngredientStruct(
        title: data['title'] as String?,
        quantity: data['quantity'] as String?,
      );

  static RecipeIngredientStruct? maybeFromMap(dynamic data) => data is Map
      ? RecipeIngredientStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'title': _title,
        'quantity': _quantity,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'quantity': serializeParam(
          _quantity,
          ParamType.String,
        ),
      }.withoutNulls;

  static RecipeIngredientStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      RecipeIngredientStruct(
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        quantity: deserializeParam(
          data['quantity'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'RecipeIngredientStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RecipeIngredientStruct &&
        title == other.title &&
        quantity == other.quantity;
  }

  @override
  int get hashCode => const ListEquality().hash([title, quantity]);
}

RecipeIngredientStruct createRecipeIngredientStruct({
  String? title,
  String? quantity,
}) =>
    RecipeIngredientStruct(
      title: title,
      quantity: quantity,
    );

// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RecipeItemsStruct extends BaseStruct {
  RecipeItemsStruct({
    String? recipeName,
    List<String>? ingredients,
  })  : _recipeName = recipeName,
        _ingredients = ingredients;

  // "recipeName" field.
  String? _recipeName;
  String get recipeName => _recipeName ?? '';
  set recipeName(String? val) => _recipeName = val;

  bool hasRecipeName() => _recipeName != null;

  // "ingredients" field.
  List<String>? _ingredients;
  List<String> get ingredients => _ingredients ?? const [];
  set ingredients(List<String>? val) => _ingredients = val;

  void updateIngredients(Function(List<String>) updateFn) {
    updateFn(_ingredients ??= []);
  }

  bool hasIngredients() => _ingredients != null;

  static RecipeItemsStruct fromMap(Map<String, dynamic> data) =>
      RecipeItemsStruct(
        recipeName: data['recipeName'] as String?,
        ingredients: getDataList(data['ingredients']),
      );

  static RecipeItemsStruct? maybeFromMap(dynamic data) => data is Map
      ? RecipeItemsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'recipeName': _recipeName,
        'ingredients': _ingredients,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'recipeName': serializeParam(
          _recipeName,
          ParamType.String,
        ),
        'ingredients': serializeParam(
          _ingredients,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static RecipeItemsStruct fromSerializableMap(Map<String, dynamic> data) =>
      RecipeItemsStruct(
        recipeName: deserializeParam(
          data['recipeName'],
          ParamType.String,
          false,
        ),
        ingredients: deserializeParam<String>(
          data['ingredients'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'RecipeItemsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is RecipeItemsStruct &&
        recipeName == other.recipeName &&
        listEquality.equals(ingredients, other.ingredients);
  }

  @override
  int get hashCode => const ListEquality().hash([recipeName, ingredients]);
}

RecipeItemsStruct createRecipeItemsStruct({
  String? recipeName,
}) =>
    RecipeItemsStruct(
      recipeName: recipeName,
    );

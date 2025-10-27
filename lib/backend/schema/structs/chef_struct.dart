// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChefStruct extends BaseStruct {
  ChefStruct({
    String? name,
    double? followers,
    String? image,
    List<CategoryStruct>? categories,
    List<RecipeStruct>? recipes,
    String? decription,
    int? recipeCount,
  })  : _name = name,
        _followers = followers,
        _image = image,
        _categories = categories,
        _recipes = recipes,
        _decription = decription,
        _recipeCount = recipeCount;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "followers" field.
  double? _followers;
  double get followers => _followers ?? 0.0;
  set followers(double? val) => _followers = val;

  void incrementFollowers(double amount) => followers = followers + amount;

  bool hasFollowers() => _followers != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "categories" field.
  List<CategoryStruct>? _categories;
  List<CategoryStruct> get categories => _categories ?? const [];
  set categories(List<CategoryStruct>? val) => _categories = val;

  void updateCategories(Function(List<CategoryStruct>) updateFn) {
    updateFn(_categories ??= []);
  }

  bool hasCategories() => _categories != null;

  // "recipes" field.
  List<RecipeStruct>? _recipes;
  List<RecipeStruct> get recipes => _recipes ?? const [];
  set recipes(List<RecipeStruct>? val) => _recipes = val;

  void updateRecipes(Function(List<RecipeStruct>) updateFn) {
    updateFn(_recipes ??= []);
  }

  bool hasRecipes() => _recipes != null;

  // "decription" field.
  String? _decription;
  String get decription => _decription ?? '';
  set decription(String? val) => _decription = val;

  bool hasDecription() => _decription != null;

  // "recipeCount" field.
  int? _recipeCount;
  int get recipeCount => _recipeCount ?? 0;
  set recipeCount(int? val) => _recipeCount = val;

  void incrementRecipeCount(int amount) => recipeCount = recipeCount + amount;

  bool hasRecipeCount() => _recipeCount != null;

  static ChefStruct fromMap(Map<String, dynamic> data) => ChefStruct(
        name: data['name'] as String?,
        followers: castToType<double>(data['followers']),
        image: data['image'] as String?,
        categories: getStructList(
          data['categories'],
          CategoryStruct.fromMap,
        ),
        recipes: getStructList(
          data['recipes'],
          RecipeStruct.fromMap,
        ),
        decription: data['decription'] as String?,
        recipeCount: castToType<int>(data['recipeCount']),
      );

  static ChefStruct? maybeFromMap(dynamic data) =>
      data is Map ? ChefStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'followers': _followers,
        'image': _image,
        'categories': _categories?.map((e) => e.toMap()).toList(),
        'recipes': _recipes?.map((e) => e.toMap()).toList(),
        'decription': _decription,
        'recipeCount': _recipeCount,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'followers': serializeParam(
          _followers,
          ParamType.double,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'categories': serializeParam(
          _categories,
          ParamType.DataStruct,
          isList: true,
        ),
        'recipes': serializeParam(
          _recipes,
          ParamType.DataStruct,
          isList: true,
        ),
        'decription': serializeParam(
          _decription,
          ParamType.String,
        ),
        'recipeCount': serializeParam(
          _recipeCount,
          ParamType.int,
        ),
      }.withoutNulls;

  static ChefStruct fromSerializableMap(Map<String, dynamic> data) =>
      ChefStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        followers: deserializeParam(
          data['followers'],
          ParamType.double,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        categories: deserializeStructParam<CategoryStruct>(
          data['categories'],
          ParamType.DataStruct,
          true,
          structBuilder: CategoryStruct.fromSerializableMap,
        ),
        recipes: deserializeStructParam<RecipeStruct>(
          data['recipes'],
          ParamType.DataStruct,
          true,
          structBuilder: RecipeStruct.fromSerializableMap,
        ),
        decription: deserializeParam(
          data['decription'],
          ParamType.String,
          false,
        ),
        recipeCount: deserializeParam(
          data['recipeCount'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ChefStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ChefStruct &&
        name == other.name &&
        followers == other.followers &&
        image == other.image &&
        listEquality.equals(categories, other.categories) &&
        listEquality.equals(recipes, other.recipes) &&
        decription == other.decription &&
        recipeCount == other.recipeCount;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [name, followers, image, categories, recipes, decription, recipeCount]);
}

ChefStruct createChefStruct({
  String? name,
  double? followers,
  String? image,
  String? decription,
  int? recipeCount,
}) =>
    ChefStruct(
      name: name,
      followers: followers,
      image: image,
      decription: decription,
      recipeCount: recipeCount,
    );

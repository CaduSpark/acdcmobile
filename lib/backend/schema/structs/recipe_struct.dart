// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RecipeStruct extends BaseStruct {
  RecipeStruct({
    String? title,
    String? image,
    List<RecipeIngredientStruct>? ingredients,
    List<RecipeStepStruct>? steps,
    String? category,
    String? time,
    String? serving,
    String? difficulty,
    ChefStruct? chef,
    bool? isFav,
    int? id,
    String? description,
    String? url,
  })  : _title = title,
        _image = image,
        _ingredients = ingredients,
        _steps = steps,
        _category = category,
        _time = time,
        _serving = serving,
        _difficulty = difficulty,
        _chef = chef,
        _isFav = isFav,
        _id = id,
        _description = description,
        _url = url;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "ingredients" field.
  List<RecipeIngredientStruct>? _ingredients;
  List<RecipeIngredientStruct> get ingredients => _ingredients ?? const [];
  set ingredients(List<RecipeIngredientStruct>? val) => _ingredients = val;

  void updateIngredients(Function(List<RecipeIngredientStruct>) updateFn) {
    updateFn(_ingredients ??= []);
  }

  bool hasIngredients() => _ingredients != null;

  // "steps" field.
  List<RecipeStepStruct>? _steps;
  List<RecipeStepStruct> get steps => _steps ?? const [];
  set steps(List<RecipeStepStruct>? val) => _steps = val;

  void updateSteps(Function(List<RecipeStepStruct>) updateFn) {
    updateFn(_steps ??= []);
  }

  bool hasSteps() => _steps != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  set category(String? val) => _category = val;

  bool hasCategory() => _category != null;

  // "time" field.
  String? _time;
  String get time => _time ?? '';
  set time(String? val) => _time = val;

  bool hasTime() => _time != null;

  // "serving" field.
  String? _serving;
  String get serving => _serving ?? '';
  set serving(String? val) => _serving = val;

  bool hasServing() => _serving != null;

  // "difficulty" field.
  String? _difficulty;
  String get difficulty => _difficulty ?? '';
  set difficulty(String? val) => _difficulty = val;

  bool hasDifficulty() => _difficulty != null;

  // "chef" field.
  ChefStruct? _chef;
  ChefStruct get chef => _chef ?? ChefStruct();
  set chef(ChefStruct? val) => _chef = val;

  void updateChef(Function(ChefStruct) updateFn) {
    updateFn(_chef ??= ChefStruct());
  }

  bool hasChef() => _chef != null;

  // "isFav" field.
  bool? _isFav;
  bool get isFav => _isFav ?? false;
  set isFav(bool? val) => _isFav = val;

  bool hasIsFav() => _isFav != null;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "url" field.
  String? _url;
  String get url => _url ?? '';
  set url(String? val) => _url = val;

  bool hasUrl() => _url != null;

  static RecipeStruct fromMap(Map<String, dynamic> data) => RecipeStruct(
        title: data['title'] as String?,
        image: data['image'] as String?,
        ingredients: getStructList(
          data['ingredients'],
          RecipeIngredientStruct.fromMap,
        ),
        steps: getStructList(
          data['steps'],
          RecipeStepStruct.fromMap,
        ),
        category: data['category'] as String?,
        time: data['time'] as String?,
        serving: data['serving'] as String?,
        difficulty: data['difficulty'] as String?,
        chef: data['chef'] is ChefStruct
            ? data['chef']
            : ChefStruct.maybeFromMap(data['chef']),
        isFav: data['isFav'] as bool?,
        id: castToType<int>(data['id']),
        description: data['description'] as String?,
        url: data['url'] as String?,
      );

  static RecipeStruct? maybeFromMap(dynamic data) =>
      data is Map ? RecipeStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'title': _title,
        'image': _image,
        'ingredients': _ingredients?.map((e) => e.toMap()).toList(),
        'steps': _steps?.map((e) => e.toMap()).toList(),
        'category': _category,
        'time': _time,
        'serving': _serving,
        'difficulty': _difficulty,
        'chef': _chef?.toMap(),
        'isFav': _isFav,
        'id': _id,
        'description': _description,
        'url': _url,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'ingredients': serializeParam(
          _ingredients,
          ParamType.DataStruct,
          isList: true,
        ),
        'steps': serializeParam(
          _steps,
          ParamType.DataStruct,
          isList: true,
        ),
        'category': serializeParam(
          _category,
          ParamType.String,
        ),
        'time': serializeParam(
          _time,
          ParamType.String,
        ),
        'serving': serializeParam(
          _serving,
          ParamType.String,
        ),
        'difficulty': serializeParam(
          _difficulty,
          ParamType.String,
        ),
        'chef': serializeParam(
          _chef,
          ParamType.DataStruct,
        ),
        'isFav': serializeParam(
          _isFav,
          ParamType.bool,
        ),
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'url': serializeParam(
          _url,
          ParamType.String,
        ),
      }.withoutNulls;

  static RecipeStruct fromSerializableMap(Map<String, dynamic> data) =>
      RecipeStruct(
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        ingredients: deserializeStructParam<RecipeIngredientStruct>(
          data['ingredients'],
          ParamType.DataStruct,
          true,
          structBuilder: RecipeIngredientStruct.fromSerializableMap,
        ),
        steps: deserializeStructParam<RecipeStepStruct>(
          data['steps'],
          ParamType.DataStruct,
          true,
          structBuilder: RecipeStepStruct.fromSerializableMap,
        ),
        category: deserializeParam(
          data['category'],
          ParamType.String,
          false,
        ),
        time: deserializeParam(
          data['time'],
          ParamType.String,
          false,
        ),
        serving: deserializeParam(
          data['serving'],
          ParamType.String,
          false,
        ),
        difficulty: deserializeParam(
          data['difficulty'],
          ParamType.String,
          false,
        ),
        chef: deserializeStructParam(
          data['chef'],
          ParamType.DataStruct,
          false,
          structBuilder: ChefStruct.fromSerializableMap,
        ),
        isFav: deserializeParam(
          data['isFav'],
          ParamType.bool,
          false,
        ),
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        url: deserializeParam(
          data['url'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'RecipeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is RecipeStruct &&
        title == other.title &&
        image == other.image &&
        listEquality.equals(ingredients, other.ingredients) &&
        listEquality.equals(steps, other.steps) &&
        category == other.category &&
        time == other.time &&
        serving == other.serving &&
        difficulty == other.difficulty &&
        chef == other.chef &&
        isFav == other.isFav &&
        id == other.id &&
        description == other.description &&
        url == other.url;
  }

  @override
  int get hashCode => const ListEquality().hash([
        title,
        image,
        ingredients,
        steps,
        category,
        time,
        serving,
        difficulty,
        chef,
        isFav,
        id,
        description,
        url
      ]);
}

RecipeStruct createRecipeStruct({
  String? title,
  String? image,
  String? category,
  String? time,
  String? serving,
  String? difficulty,
  ChefStruct? chef,
  bool? isFav,
  int? id,
  String? description,
  String? url,
}) =>
    RecipeStruct(
      title: title,
      image: image,
      category: category,
      time: time,
      serving: serving,
      difficulty: difficulty,
      chef: chef ?? ChefStruct(),
      isFav: isFav,
      id: id,
      description: description,
      url: url,
    );

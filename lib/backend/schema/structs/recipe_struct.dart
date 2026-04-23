// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RecipeStruct extends BaseStruct {
  RecipeStruct({
    int? id,
    String? title,
    int? prepTime,
    int? cookTime,
    int? ingredientCount,
    int? serves,
    int? course,
    int? cuisine,
    int? salty,
    int? savory,
    int? bitter,
    int? sour,
    String? spicy,
    int? sweet,
    String? description,
    int? userImportanceValue,
    String? userImportanceText,
    bool? userFav,
  })  : _id = id,
        _title = title,
        _prepTime = prepTime,
        _cookTime = cookTime,
        _ingredientCount = ingredientCount,
        _serves = serves,
        _course = course,
        _cuisine = cuisine,
        _salty = salty,
        _savory = savory,
        _bitter = bitter,
        _sour = sour,
        _spicy = spicy,
        _sweet = sweet,
        _description = description,
        _userImportanceValue = userImportanceValue,
        _userImportanceText = userImportanceText,
        _userFav = userFav;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "prep_time" field.
  int? _prepTime;
  int get prepTime => _prepTime ?? 0;
  set prepTime(int? val) => _prepTime = val;

  void incrementPrepTime(int amount) => prepTime = prepTime + amount;

  bool hasPrepTime() => _prepTime != null;

  // "cook_time" field.
  int? _cookTime;
  int get cookTime => _cookTime ?? 0;
  set cookTime(int? val) => _cookTime = val;

  void incrementCookTime(int amount) => cookTime = cookTime + amount;

  bool hasCookTime() => _cookTime != null;

  // "ingredient_count" field.
  int? _ingredientCount;
  int get ingredientCount => _ingredientCount ?? 0;
  set ingredientCount(int? val) => _ingredientCount = val;

  void incrementIngredientCount(int amount) =>
      ingredientCount = ingredientCount + amount;

  bool hasIngredientCount() => _ingredientCount != null;

  // "serves" field.
  int? _serves;
  int get serves => _serves ?? 0;
  set serves(int? val) => _serves = val;

  void incrementServes(int amount) => serves = serves + amount;

  bool hasServes() => _serves != null;

  // "course" field.
  int? _course;
  int get course => _course ?? 0;
  set course(int? val) => _course = val;

  void incrementCourse(int amount) => course = course + amount;

  bool hasCourse() => _course != null;

  // "cuisine" field.
  int? _cuisine;
  int get cuisine => _cuisine ?? 0;
  set cuisine(int? val) => _cuisine = val;

  void incrementCuisine(int amount) => cuisine = cuisine + amount;

  bool hasCuisine() => _cuisine != null;

  // "salty" field.
  int? _salty;
  int get salty => _salty ?? 0;
  set salty(int? val) => _salty = val;

  void incrementSalty(int amount) => salty = salty + amount;

  bool hasSalty() => _salty != null;

  // "savory" field.
  int? _savory;
  int get savory => _savory ?? 0;
  set savory(int? val) => _savory = val;

  void incrementSavory(int amount) => savory = savory + amount;

  bool hasSavory() => _savory != null;

  // "bitter" field.
  int? _bitter;
  int get bitter => _bitter ?? 0;
  set bitter(int? val) => _bitter = val;

  void incrementBitter(int amount) => bitter = bitter + amount;

  bool hasBitter() => _bitter != null;

  // "sour" field.
  int? _sour;
  int get sour => _sour ?? 0;
  set sour(int? val) => _sour = val;

  void incrementSour(int amount) => sour = sour + amount;

  bool hasSour() => _sour != null;

  // "spicy" field.
  String? _spicy;
  String get spicy => _spicy ?? '';
  set spicy(String? val) => _spicy = val;

  bool hasSpicy() => _spicy != null;

  // "sweet" field.
  int? _sweet;
  int get sweet => _sweet ?? 0;
  set sweet(int? val) => _sweet = val;

  void incrementSweet(int amount) => sweet = sweet + amount;

  bool hasSweet() => _sweet != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "user_importance_value" field.
  int? _userImportanceValue;
  int get userImportanceValue => _userImportanceValue ?? 0;
  set userImportanceValue(int? val) => _userImportanceValue = val;

  void incrementUserImportanceValue(int amount) =>
      userImportanceValue = userImportanceValue + amount;

  bool hasUserImportanceValue() => _userImportanceValue != null;

  // "user_importance_text" field.
  String? _userImportanceText;
  String get userImportanceText => _userImportanceText ?? '';
  set userImportanceText(String? val) => _userImportanceText = val;

  bool hasUserImportanceText() => _userImportanceText != null;

  // "user_fav" field.
  bool? _userFav;
  bool get userFav => _userFav ?? false;
  set userFav(bool? val) => _userFav = val;

  bool hasUserFav() => _userFav != null;

  static RecipeStruct fromMap(Map<String, dynamic> data) => RecipeStruct(
        id: castToType<int>(data['id']),
        title: data['title'] as String?,
        prepTime: castToType<int>(data['prep_time']),
        cookTime: castToType<int>(data['cook_time']),
        ingredientCount: castToType<int>(data['ingredient_count']),
        serves: castToType<int>(data['serves']),
        course: castToType<int>(data['course']),
        cuisine: castToType<int>(data['cuisine']),
        salty: castToType<int>(data['salty']),
        savory: castToType<int>(data['savory']),
        bitter: castToType<int>(data['bitter']),
        sour: castToType<int>(data['sour']),
        spicy: data['spicy'] as String?,
        sweet: castToType<int>(data['sweet']),
        description: data['description'] as String?,
        userImportanceValue: castToType<int>(data['user_importance_value']),
        userImportanceText: data['user_importance_text'] as String?,
        userFav: data['user_fav'] as bool?,
      );

  static RecipeStruct? maybeFromMap(dynamic data) =>
      data is Map ? RecipeStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'title': _title,
        'prep_time': _prepTime,
        'cook_time': _cookTime,
        'ingredient_count': _ingredientCount,
        'serves': _serves,
        'course': _course,
        'cuisine': _cuisine,
        'salty': _salty,
        'savory': _savory,
        'bitter': _bitter,
        'sour': _sour,
        'spicy': _spicy,
        'sweet': _sweet,
        'description': _description,
        'user_importance_value': _userImportanceValue,
        'user_importance_text': _userImportanceText,
        'user_fav': _userFav,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'prep_time': serializeParam(
          _prepTime,
          ParamType.int,
        ),
        'cook_time': serializeParam(
          _cookTime,
          ParamType.int,
        ),
        'ingredient_count': serializeParam(
          _ingredientCount,
          ParamType.int,
        ),
        'serves': serializeParam(
          _serves,
          ParamType.int,
        ),
        'course': serializeParam(
          _course,
          ParamType.int,
        ),
        'cuisine': serializeParam(
          _cuisine,
          ParamType.int,
        ),
        'salty': serializeParam(
          _salty,
          ParamType.int,
        ),
        'savory': serializeParam(
          _savory,
          ParamType.int,
        ),
        'bitter': serializeParam(
          _bitter,
          ParamType.int,
        ),
        'sour': serializeParam(
          _sour,
          ParamType.int,
        ),
        'spicy': serializeParam(
          _spicy,
          ParamType.String,
        ),
        'sweet': serializeParam(
          _sweet,
          ParamType.int,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'user_importance_value': serializeParam(
          _userImportanceValue,
          ParamType.int,
        ),
        'user_importance_text': serializeParam(
          _userImportanceText,
          ParamType.String,
        ),
        'user_fav': serializeParam(
          _userFav,
          ParamType.bool,
        ),
      }.withoutNulls;

  static RecipeStruct fromSerializableMap(Map<String, dynamic> data) =>
      RecipeStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        prepTime: deserializeParam(
          data['prep_time'],
          ParamType.int,
          false,
        ),
        cookTime: deserializeParam(
          data['cook_time'],
          ParamType.int,
          false,
        ),
        ingredientCount: deserializeParam(
          data['ingredient_count'],
          ParamType.int,
          false,
        ),
        serves: deserializeParam(
          data['serves'],
          ParamType.int,
          false,
        ),
        course: deserializeParam(
          data['course'],
          ParamType.int,
          false,
        ),
        cuisine: deserializeParam(
          data['cuisine'],
          ParamType.int,
          false,
        ),
        salty: deserializeParam(
          data['salty'],
          ParamType.int,
          false,
        ),
        savory: deserializeParam(
          data['savory'],
          ParamType.int,
          false,
        ),
        bitter: deserializeParam(
          data['bitter'],
          ParamType.int,
          false,
        ),
        sour: deserializeParam(
          data['sour'],
          ParamType.int,
          false,
        ),
        spicy: deserializeParam(
          data['spicy'],
          ParamType.String,
          false,
        ),
        sweet: deserializeParam(
          data['sweet'],
          ParamType.int,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        userImportanceValue: deserializeParam(
          data['user_importance_value'],
          ParamType.int,
          false,
        ),
        userImportanceText: deserializeParam(
          data['user_importance_text'],
          ParamType.String,
          false,
        ),
        userFav: deserializeParam(
          data['user_fav'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'RecipeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RecipeStruct &&
        id == other.id &&
        title == other.title &&
        prepTime == other.prepTime &&
        cookTime == other.cookTime &&
        ingredientCount == other.ingredientCount &&
        serves == other.serves &&
        course == other.course &&
        cuisine == other.cuisine &&
        salty == other.salty &&
        savory == other.savory &&
        bitter == other.bitter &&
        sour == other.sour &&
        spicy == other.spicy &&
        sweet == other.sweet &&
        description == other.description &&
        userImportanceValue == other.userImportanceValue &&
        userImportanceText == other.userImportanceText &&
        userFav == other.userFav;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        title,
        prepTime,
        cookTime,
        ingredientCount,
        serves,
        course,
        cuisine,
        salty,
        savory,
        bitter,
        sour,
        spicy,
        sweet,
        description,
        userImportanceValue,
        userImportanceText,
        userFav
      ]);
}

RecipeStruct createRecipeStruct({
  int? id,
  String? title,
  int? prepTime,
  int? cookTime,
  int? ingredientCount,
  int? serves,
  int? course,
  int? cuisine,
  int? salty,
  int? savory,
  int? bitter,
  int? sour,
  String? spicy,
  int? sweet,
  String? description,
  int? userImportanceValue,
  String? userImportanceText,
  bool? userFav,
}) =>
    RecipeStruct(
      id: id,
      title: title,
      prepTime: prepTime,
      cookTime: cookTime,
      ingredientCount: ingredientCount,
      serves: serves,
      course: course,
      cuisine: cuisine,
      salty: salty,
      savory: savory,
      bitter: bitter,
      sour: sour,
      spicy: spicy,
      sweet: sweet,
      description: description,
      userImportanceValue: userImportanceValue,
      userImportanceText: userImportanceText,
      userFav: userFav,
    );

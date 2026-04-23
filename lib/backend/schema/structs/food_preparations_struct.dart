// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodPreparationsStruct extends BaseStruct {
  FoodPreparationsStruct({
    int? id,
    String? title,
    String? category,
    String? commonFoods,
    String? description,
    String? image,
    String? warning1,
    String? tip1,
    String? foodImpValue,
    int? userImportanceVal,
    String? userImportanceText,
    String? feedback,
  })  : _id = id,
        _title = title,
        _category = category,
        _commonFoods = commonFoods,
        _description = description,
        _image = image,
        _warning1 = warning1,
        _tip1 = tip1,
        _foodImpValue = foodImpValue,
        _userImportanceVal = userImportanceVal,
        _userImportanceText = userImportanceText,
        _feedback = feedback;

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

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  set category(String? val) => _category = val;

  bool hasCategory() => _category != null;

  // "common_foods" field.
  String? _commonFoods;
  String get commonFoods => _commonFoods ?? '';
  set commonFoods(String? val) => _commonFoods = val;

  bool hasCommonFoods() => _commonFoods != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "warning1" field.
  String? _warning1;
  String get warning1 => _warning1 ?? '';
  set warning1(String? val) => _warning1 = val;

  bool hasWarning1() => _warning1 != null;

  // "tip1" field.
  String? _tip1;
  String get tip1 => _tip1 ?? '';
  set tip1(String? val) => _tip1 = val;

  bool hasTip1() => _tip1 != null;

  // "food_imp_value" field.
  String? _foodImpValue;
  String get foodImpValue => _foodImpValue ?? '';
  set foodImpValue(String? val) => _foodImpValue = val;

  bool hasFoodImpValue() => _foodImpValue != null;

  // "user_importance_val" field.
  int? _userImportanceVal;
  int get userImportanceVal => _userImportanceVal ?? 0;
  set userImportanceVal(int? val) => _userImportanceVal = val;

  void incrementUserImportanceVal(int amount) =>
      userImportanceVal = userImportanceVal + amount;

  bool hasUserImportanceVal() => _userImportanceVal != null;

  // "user_importance_text" field.
  String? _userImportanceText;
  String get userImportanceText => _userImportanceText ?? '';
  set userImportanceText(String? val) => _userImportanceText = val;

  bool hasUserImportanceText() => _userImportanceText != null;

  // "feedback" field.
  String? _feedback;
  String get feedback => _feedback ?? '';
  set feedback(String? val) => _feedback = val;

  bool hasFeedback() => _feedback != null;

  static FoodPreparationsStruct fromMap(Map<String, dynamic> data) =>
      FoodPreparationsStruct(
        id: castToType<int>(data['id']),
        title: data['title'] as String?,
        category: data['category'] as String?,
        commonFoods: data['common_foods'] as String?,
        description: data['description'] as String?,
        image: data['image'] as String?,
        warning1: data['warning1'] as String?,
        tip1: data['tip1'] as String?,
        foodImpValue: data['food_imp_value'] as String?,
        userImportanceVal: castToType<int>(data['user_importance_val']),
        userImportanceText: data['user_importance_text'] as String?,
        feedback: data['feedback'] as String?,
      );

  static FoodPreparationsStruct? maybeFromMap(dynamic data) => data is Map
      ? FoodPreparationsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'title': _title,
        'category': _category,
        'common_foods': _commonFoods,
        'description': _description,
        'image': _image,
        'warning1': _warning1,
        'tip1': _tip1,
        'food_imp_value': _foodImpValue,
        'user_importance_val': _userImportanceVal,
        'user_importance_text': _userImportanceText,
        'feedback': _feedback,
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
        'category': serializeParam(
          _category,
          ParamType.String,
        ),
        'common_foods': serializeParam(
          _commonFoods,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'warning1': serializeParam(
          _warning1,
          ParamType.String,
        ),
        'tip1': serializeParam(
          _tip1,
          ParamType.String,
        ),
        'food_imp_value': serializeParam(
          _foodImpValue,
          ParamType.String,
        ),
        'user_importance_val': serializeParam(
          _userImportanceVal,
          ParamType.int,
        ),
        'user_importance_text': serializeParam(
          _userImportanceText,
          ParamType.String,
        ),
        'feedback': serializeParam(
          _feedback,
          ParamType.String,
        ),
      }.withoutNulls;

  static FoodPreparationsStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      FoodPreparationsStruct(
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
        category: deserializeParam(
          data['category'],
          ParamType.String,
          false,
        ),
        commonFoods: deserializeParam(
          data['common_foods'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        warning1: deserializeParam(
          data['warning1'],
          ParamType.String,
          false,
        ),
        tip1: deserializeParam(
          data['tip1'],
          ParamType.String,
          false,
        ),
        foodImpValue: deserializeParam(
          data['food_imp_value'],
          ParamType.String,
          false,
        ),
        userImportanceVal: deserializeParam(
          data['user_importance_val'],
          ParamType.int,
          false,
        ),
        userImportanceText: deserializeParam(
          data['user_importance_text'],
          ParamType.String,
          false,
        ),
        feedback: deserializeParam(
          data['feedback'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'FoodPreparationsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodPreparationsStruct &&
        id == other.id &&
        title == other.title &&
        category == other.category &&
        commonFoods == other.commonFoods &&
        description == other.description &&
        image == other.image &&
        warning1 == other.warning1 &&
        tip1 == other.tip1 &&
        foodImpValue == other.foodImpValue &&
        userImportanceVal == other.userImportanceVal &&
        userImportanceText == other.userImportanceText &&
        feedback == other.feedback;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        title,
        category,
        commonFoods,
        description,
        image,
        warning1,
        tip1,
        foodImpValue,
        userImportanceVal,
        userImportanceText,
        feedback
      ]);
}

FoodPreparationsStruct createFoodPreparationsStruct({
  int? id,
  String? title,
  String? category,
  String? commonFoods,
  String? description,
  String? image,
  String? warning1,
  String? tip1,
  String? foodImpValue,
  int? userImportanceVal,
  String? userImportanceText,
  String? feedback,
}) =>
    FoodPreparationsStruct(
      id: id,
      title: title,
      category: category,
      commonFoods: commonFoods,
      description: description,
      image: image,
      warning1: warning1,
      tip1: tip1,
      foodImpValue: foodImpValue,
      userImportanceVal: userImportanceVal,
      userImportanceText: userImportanceText,
      feedback: feedback,
    );

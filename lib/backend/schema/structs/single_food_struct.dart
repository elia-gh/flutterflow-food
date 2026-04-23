// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SingleFoodStruct extends BaseStruct {
  SingleFoodStruct({
    int? id,
    String? name,
    String? description,
    String? glycemicIndex,
    String? portion,
    String? portionUnit,
    String? image,
    String? grading5,
    String? grading4,
    String? grading3,
    String? grading2,
    String? grading1,
    String? gradingAvoid,
    int? userFav,
    int? userImportanceVal,
    String? userImportantText,
    String? userImportantTip,
    bool? isShoppingTipsExists,
    String? foodCategory,
    String? whyText,
    String? whyTextReferences,
    String? feedback,
    String? feedbackText,
  })  : _id = id,
        _name = name,
        _description = description,
        _glycemicIndex = glycemicIndex,
        _portion = portion,
        _portionUnit = portionUnit,
        _image = image,
        _grading5 = grading5,
        _grading4 = grading4,
        _grading3 = grading3,
        _grading2 = grading2,
        _grading1 = grading1,
        _gradingAvoid = gradingAvoid,
        _userFav = userFav,
        _userImportanceVal = userImportanceVal,
        _userImportantText = userImportantText,
        _userImportantTip = userImportantTip,
        _isShoppingTipsExists = isShoppingTipsExists,
        _foodCategory = foodCategory,
        _whyText = whyText,
        _whyTextReferences = whyTextReferences,
        _feedback = feedback,
        _feedbackText = feedbackText;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "glycemic_index" field.
  String? _glycemicIndex;
  String get glycemicIndex => _glycemicIndex ?? '';
  set glycemicIndex(String? val) => _glycemicIndex = val;

  bool hasGlycemicIndex() => _glycemicIndex != null;

  // "portion" field.
  String? _portion;
  String get portion => _portion ?? '';
  set portion(String? val) => _portion = val;

  bool hasPortion() => _portion != null;

  // "portion_unit" field.
  String? _portionUnit;
  String get portionUnit => _portionUnit ?? '';
  set portionUnit(String? val) => _portionUnit = val;

  bool hasPortionUnit() => _portionUnit != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "grading_5" field.
  String? _grading5;
  String get grading5 => _grading5 ?? '';
  set grading5(String? val) => _grading5 = val;

  bool hasGrading5() => _grading5 != null;

  // "grading_4" field.
  String? _grading4;
  String get grading4 => _grading4 ?? '';
  set grading4(String? val) => _grading4 = val;

  bool hasGrading4() => _grading4 != null;

  // "grading_3" field.
  String? _grading3;
  String get grading3 => _grading3 ?? '';
  set grading3(String? val) => _grading3 = val;

  bool hasGrading3() => _grading3 != null;

  // "grading_2" field.
  String? _grading2;
  String get grading2 => _grading2 ?? '';
  set grading2(String? val) => _grading2 = val;

  bool hasGrading2() => _grading2 != null;

  // "grading_1" field.
  String? _grading1;
  String get grading1 => _grading1 ?? '';
  set grading1(String? val) => _grading1 = val;

  bool hasGrading1() => _grading1 != null;

  // "grading_avoid" field.
  String? _gradingAvoid;
  String get gradingAvoid => _gradingAvoid ?? '';
  set gradingAvoid(String? val) => _gradingAvoid = val;

  bool hasGradingAvoid() => _gradingAvoid != null;

  // "user_fav" field.
  int? _userFav;
  int get userFav => _userFav ?? 0;
  set userFav(int? val) => _userFav = val;

  void incrementUserFav(int amount) => userFav = userFav + amount;

  bool hasUserFav() => _userFav != null;

  // "user_importance_val" field.
  int? _userImportanceVal;
  int get userImportanceVal => _userImportanceVal ?? 0;
  set userImportanceVal(int? val) => _userImportanceVal = val;

  void incrementUserImportanceVal(int amount) =>
      userImportanceVal = userImportanceVal + amount;

  bool hasUserImportanceVal() => _userImportanceVal != null;

  // "user_important_text" field.
  String? _userImportantText;
  String get userImportantText => _userImportantText ?? '';
  set userImportantText(String? val) => _userImportantText = val;

  bool hasUserImportantText() => _userImportantText != null;

  // "user_important_tip" field.
  String? _userImportantTip;
  String get userImportantTip => _userImportantTip ?? '';
  set userImportantTip(String? val) => _userImportantTip = val;

  bool hasUserImportantTip() => _userImportantTip != null;

  // "is_shopping_tips_exists" field.
  bool? _isShoppingTipsExists;
  bool get isShoppingTipsExists => _isShoppingTipsExists ?? false;
  set isShoppingTipsExists(bool? val) => _isShoppingTipsExists = val;

  bool hasIsShoppingTipsExists() => _isShoppingTipsExists != null;

  // "food_category" field.
  String? _foodCategory;
  String get foodCategory => _foodCategory ?? '';
  set foodCategory(String? val) => _foodCategory = val;

  bool hasFoodCategory() => _foodCategory != null;

  // "whyText" field.
  String? _whyText;
  String get whyText => _whyText ?? '';
  set whyText(String? val) => _whyText = val;

  bool hasWhyText() => _whyText != null;

  // "whyTextReferences" field.
  String? _whyTextReferences;
  String get whyTextReferences => _whyTextReferences ?? '';
  set whyTextReferences(String? val) => _whyTextReferences = val;

  bool hasWhyTextReferences() => _whyTextReferences != null;

  // "feedback" field.
  String? _feedback;
  String get feedback => _feedback ?? '';
  set feedback(String? val) => _feedback = val;

  bool hasFeedback() => _feedback != null;

  // "feedbackText" field.
  String? _feedbackText;
  String get feedbackText => _feedbackText ?? '';
  set feedbackText(String? val) => _feedbackText = val;

  bool hasFeedbackText() => _feedbackText != null;

  static SingleFoodStruct fromMap(Map<String, dynamic> data) =>
      SingleFoodStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        description: data['description'] as String?,
        glycemicIndex: data['glycemic_index'] as String?,
        portion: data['portion'] as String?,
        portionUnit: data['portion_unit'] as String?,
        image: data['image'] as String?,
        grading5: data['grading_5'] as String?,
        grading4: data['grading_4'] as String?,
        grading3: data['grading_3'] as String?,
        grading2: data['grading_2'] as String?,
        grading1: data['grading_1'] as String?,
        gradingAvoid: data['grading_avoid'] as String?,
        userFav: castToType<int>(data['user_fav']),
        userImportanceVal: castToType<int>(data['user_importance_val']),
        userImportantText: data['user_important_text'] as String?,
        userImportantTip: data['user_important_tip'] as String?,
        isShoppingTipsExists: data['is_shopping_tips_exists'] as bool?,
        foodCategory: data['food_category'] as String?,
        whyText: data['whyText'] as String?,
        whyTextReferences: data['whyTextReferences'] as String?,
        feedback: data['feedback'] as String?,
        feedbackText: data['feedbackText'] as String?,
      );

  static SingleFoodStruct? maybeFromMap(dynamic data) => data is Map
      ? SingleFoodStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'description': _description,
        'glycemic_index': _glycemicIndex,
        'portion': _portion,
        'portion_unit': _portionUnit,
        'image': _image,
        'grading_5': _grading5,
        'grading_4': _grading4,
        'grading_3': _grading3,
        'grading_2': _grading2,
        'grading_1': _grading1,
        'grading_avoid': _gradingAvoid,
        'user_fav': _userFav,
        'user_importance_val': _userImportanceVal,
        'user_important_text': _userImportantText,
        'user_important_tip': _userImportantTip,
        'is_shopping_tips_exists': _isShoppingTipsExists,
        'food_category': _foodCategory,
        'whyText': _whyText,
        'whyTextReferences': _whyTextReferences,
        'feedback': _feedback,
        'feedbackText': _feedbackText,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'glycemic_index': serializeParam(
          _glycemicIndex,
          ParamType.String,
        ),
        'portion': serializeParam(
          _portion,
          ParamType.String,
        ),
        'portion_unit': serializeParam(
          _portionUnit,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'grading_5': serializeParam(
          _grading5,
          ParamType.String,
        ),
        'grading_4': serializeParam(
          _grading4,
          ParamType.String,
        ),
        'grading_3': serializeParam(
          _grading3,
          ParamType.String,
        ),
        'grading_2': serializeParam(
          _grading2,
          ParamType.String,
        ),
        'grading_1': serializeParam(
          _grading1,
          ParamType.String,
        ),
        'grading_avoid': serializeParam(
          _gradingAvoid,
          ParamType.String,
        ),
        'user_fav': serializeParam(
          _userFav,
          ParamType.int,
        ),
        'user_importance_val': serializeParam(
          _userImportanceVal,
          ParamType.int,
        ),
        'user_important_text': serializeParam(
          _userImportantText,
          ParamType.String,
        ),
        'user_important_tip': serializeParam(
          _userImportantTip,
          ParamType.String,
        ),
        'is_shopping_tips_exists': serializeParam(
          _isShoppingTipsExists,
          ParamType.bool,
        ),
        'food_category': serializeParam(
          _foodCategory,
          ParamType.String,
        ),
        'whyText': serializeParam(
          _whyText,
          ParamType.String,
        ),
        'whyTextReferences': serializeParam(
          _whyTextReferences,
          ParamType.String,
        ),
        'feedback': serializeParam(
          _feedback,
          ParamType.String,
        ),
        'feedbackText': serializeParam(
          _feedbackText,
          ParamType.String,
        ),
      }.withoutNulls;

  static SingleFoodStruct fromSerializableMap(Map<String, dynamic> data) =>
      SingleFoodStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        glycemicIndex: deserializeParam(
          data['glycemic_index'],
          ParamType.String,
          false,
        ),
        portion: deserializeParam(
          data['portion'],
          ParamType.String,
          false,
        ),
        portionUnit: deserializeParam(
          data['portion_unit'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        grading5: deserializeParam(
          data['grading_5'],
          ParamType.String,
          false,
        ),
        grading4: deserializeParam(
          data['grading_4'],
          ParamType.String,
          false,
        ),
        grading3: deserializeParam(
          data['grading_3'],
          ParamType.String,
          false,
        ),
        grading2: deserializeParam(
          data['grading_2'],
          ParamType.String,
          false,
        ),
        grading1: deserializeParam(
          data['grading_1'],
          ParamType.String,
          false,
        ),
        gradingAvoid: deserializeParam(
          data['grading_avoid'],
          ParamType.String,
          false,
        ),
        userFav: deserializeParam(
          data['user_fav'],
          ParamType.int,
          false,
        ),
        userImportanceVal: deserializeParam(
          data['user_importance_val'],
          ParamType.int,
          false,
        ),
        userImportantText: deserializeParam(
          data['user_important_text'],
          ParamType.String,
          false,
        ),
        userImportantTip: deserializeParam(
          data['user_important_tip'],
          ParamType.String,
          false,
        ),
        isShoppingTipsExists: deserializeParam(
          data['is_shopping_tips_exists'],
          ParamType.bool,
          false,
        ),
        foodCategory: deserializeParam(
          data['food_category'],
          ParamType.String,
          false,
        ),
        whyText: deserializeParam(
          data['whyText'],
          ParamType.String,
          false,
        ),
        whyTextReferences: deserializeParam(
          data['whyTextReferences'],
          ParamType.String,
          false,
        ),
        feedback: deserializeParam(
          data['feedback'],
          ParamType.String,
          false,
        ),
        feedbackText: deserializeParam(
          data['feedbackText'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'SingleFoodStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SingleFoodStruct &&
        id == other.id &&
        name == other.name &&
        description == other.description &&
        glycemicIndex == other.glycemicIndex &&
        portion == other.portion &&
        portionUnit == other.portionUnit &&
        image == other.image &&
        grading5 == other.grading5 &&
        grading4 == other.grading4 &&
        grading3 == other.grading3 &&
        grading2 == other.grading2 &&
        grading1 == other.grading1 &&
        gradingAvoid == other.gradingAvoid &&
        userFav == other.userFav &&
        userImportanceVal == other.userImportanceVal &&
        userImportantText == other.userImportantText &&
        userImportantTip == other.userImportantTip &&
        isShoppingTipsExists == other.isShoppingTipsExists &&
        foodCategory == other.foodCategory &&
        whyText == other.whyText &&
        whyTextReferences == other.whyTextReferences &&
        feedback == other.feedback &&
        feedbackText == other.feedbackText;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        name,
        description,
        glycemicIndex,
        portion,
        portionUnit,
        image,
        grading5,
        grading4,
        grading3,
        grading2,
        grading1,
        gradingAvoid,
        userFav,
        userImportanceVal,
        userImportantText,
        userImportantTip,
        isShoppingTipsExists,
        foodCategory,
        whyText,
        whyTextReferences,
        feedback,
        feedbackText
      ]);
}

SingleFoodStruct createSingleFoodStruct({
  int? id,
  String? name,
  String? description,
  String? glycemicIndex,
  String? portion,
  String? portionUnit,
  String? image,
  String? grading5,
  String? grading4,
  String? grading3,
  String? grading2,
  String? grading1,
  String? gradingAvoid,
  int? userFav,
  int? userImportanceVal,
  String? userImportantText,
  String? userImportantTip,
  bool? isShoppingTipsExists,
  String? foodCategory,
  String? whyText,
  String? whyTextReferences,
  String? feedback,
  String? feedbackText,
}) =>
    SingleFoodStruct(
      id: id,
      name: name,
      description: description,
      glycemicIndex: glycemicIndex,
      portion: portion,
      portionUnit: portionUnit,
      image: image,
      grading5: grading5,
      grading4: grading4,
      grading3: grading3,
      grading2: grading2,
      grading1: grading1,
      gradingAvoid: gradingAvoid,
      userFav: userFav,
      userImportanceVal: userImportanceVal,
      userImportantText: userImportantText,
      userImportantTip: userImportantTip,
      isShoppingTipsExists: isShoppingTipsExists,
      foodCategory: foodCategory,
      whyText: whyText,
      whyTextReferences: whyTextReferences,
      feedback: feedback,
      feedbackText: feedbackText,
    );

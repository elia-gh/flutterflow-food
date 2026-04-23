// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodItemStruct extends BaseStruct {
  FoodItemStruct({
    String? id,
    String? name,
    String? description,
    bool? userFav,
    int? userImportanceVal,
    String? userImportanceText,
    String? glycemicIndex,
    String? portion,
    String? portionUnit,
    String? propsCommonKcal,
  })  : _id = id,
        _name = name,
        _description = description,
        _userFav = userFav,
        _userImportanceVal = userImportanceVal,
        _userImportanceText = userImportanceText,
        _glycemicIndex = glycemicIndex,
        _portion = portion,
        _portionUnit = portionUnit,
        _propsCommonKcal = propsCommonKcal;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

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

  // "user_fav" field.
  bool? _userFav;
  bool get userFav => _userFav ?? false;
  set userFav(bool? val) => _userFav = val;

  bool hasUserFav() => _userFav != null;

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

  // "props_common_kcal" field.
  String? _propsCommonKcal;
  String get propsCommonKcal => _propsCommonKcal ?? '';
  set propsCommonKcal(String? val) => _propsCommonKcal = val;

  bool hasPropsCommonKcal() => _propsCommonKcal != null;

  static FoodItemStruct fromMap(Map<String, dynamic> data) => FoodItemStruct(
        id: data['id'] as String?,
        name: data['name'] as String?,
        description: data['description'] as String?,
        userFav: data['user_fav'] as bool?,
        userImportanceVal: castToType<int>(data['user_importance_val']),
        userImportanceText: data['user_importance_text'] as String?,
        glycemicIndex: data['glycemic_index'] as String?,
        portion: data['portion'] as String?,
        portionUnit: data['portion_unit'] as String?,
        propsCommonKcal: data['props_common_kcal'] as String?,
      );

  static FoodItemStruct? maybeFromMap(dynamic data) =>
      data is Map ? FoodItemStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'description': _description,
        'user_fav': _userFav,
        'user_importance_val': _userImportanceVal,
        'user_importance_text': _userImportanceText,
        'glycemic_index': _glycemicIndex,
        'portion': _portion,
        'portion_unit': _portionUnit,
        'props_common_kcal': _propsCommonKcal,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'user_fav': serializeParam(
          _userFav,
          ParamType.bool,
        ),
        'user_importance_val': serializeParam(
          _userImportanceVal,
          ParamType.int,
        ),
        'user_importance_text': serializeParam(
          _userImportanceText,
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
        'props_common_kcal': serializeParam(
          _propsCommonKcal,
          ParamType.String,
        ),
      }.withoutNulls;

  static FoodItemStruct fromSerializableMap(Map<String, dynamic> data) =>
      FoodItemStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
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
        userFav: deserializeParam(
          data['user_fav'],
          ParamType.bool,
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
        propsCommonKcal: deserializeParam(
          data['props_common_kcal'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'FoodItemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodItemStruct &&
        id == other.id &&
        name == other.name &&
        description == other.description &&
        userFav == other.userFav &&
        userImportanceVal == other.userImportanceVal &&
        userImportanceText == other.userImportanceText &&
        glycemicIndex == other.glycemicIndex &&
        portion == other.portion &&
        portionUnit == other.portionUnit &&
        propsCommonKcal == other.propsCommonKcal;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        name,
        description,
        userFav,
        userImportanceVal,
        userImportanceText,
        glycemicIndex,
        portion,
        portionUnit,
        propsCommonKcal
      ]);
}

FoodItemStruct createFoodItemStruct({
  String? id,
  String? name,
  String? description,
  bool? userFav,
  int? userImportanceVal,
  String? userImportanceText,
  String? glycemicIndex,
  String? portion,
  String? portionUnit,
  String? propsCommonKcal,
}) =>
    FoodItemStruct(
      id: id,
      name: name,
      description: description,
      userFav: userFav,
      userImportanceVal: userImportanceVal,
      userImportanceText: userImportanceText,
      glycemicIndex: glycemicIndex,
      portion: portion,
      portionUnit: portionUnit,
      propsCommonKcal: propsCommonKcal,
    );

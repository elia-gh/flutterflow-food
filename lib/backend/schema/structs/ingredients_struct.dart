// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IngredientsStruct extends BaseStruct {
  IngredientsStruct({
    int? id,
    int? foodId,
    String? name,
    String? amount,
    int? sortOrder,
    String? foodName,
    String? foodImpValue,
    String? prep,
    String? unit,
    int? userImportanceVal,
    String? userImportanceText,
  })  : _id = id,
        _foodId = foodId,
        _name = name,
        _amount = amount,
        _sortOrder = sortOrder,
        _foodName = foodName,
        _foodImpValue = foodImpValue,
        _prep = prep,
        _unit = unit,
        _userImportanceVal = userImportanceVal,
        _userImportanceText = userImportanceText;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "food_id" field.
  int? _foodId;
  int get foodId => _foodId ?? 0;
  set foodId(int? val) => _foodId = val;

  void incrementFoodId(int amount) => foodId = foodId + amount;

  bool hasFoodId() => _foodId != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "amount" field.
  String? _amount;
  String get amount => _amount ?? '';
  set amount(String? val) => _amount = val;

  bool hasAmount() => _amount != null;

  // "sort_order" field.
  int? _sortOrder;
  int get sortOrder => _sortOrder ?? 0;
  set sortOrder(int? val) => _sortOrder = val;

  void incrementSortOrder(int amount) => sortOrder = sortOrder + amount;

  bool hasSortOrder() => _sortOrder != null;

  // "food_name" field.
  String? _foodName;
  String get foodName => _foodName ?? '';
  set foodName(String? val) => _foodName = val;

  bool hasFoodName() => _foodName != null;

  // "food_imp_value" field.
  String? _foodImpValue;
  String get foodImpValue => _foodImpValue ?? '';
  set foodImpValue(String? val) => _foodImpValue = val;

  bool hasFoodImpValue() => _foodImpValue != null;

  // "prep" field.
  String? _prep;
  String get prep => _prep ?? '';
  set prep(String? val) => _prep = val;

  bool hasPrep() => _prep != null;

  // "unit" field.
  String? _unit;
  String get unit => _unit ?? '';
  set unit(String? val) => _unit = val;

  bool hasUnit() => _unit != null;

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

  static IngredientsStruct fromMap(Map<String, dynamic> data) =>
      IngredientsStruct(
        id: castToType<int>(data['id']),
        foodId: castToType<int>(data['food_id']),
        name: data['name'] as String?,
        amount: data['amount'] as String?,
        sortOrder: castToType<int>(data['sort_order']),
        foodName: data['food_name'] as String?,
        foodImpValue: data['food_imp_value'] as String?,
        prep: data['prep'] as String?,
        unit: data['unit'] as String?,
        userImportanceVal: castToType<int>(data['user_importance_val']),
        userImportanceText: data['user_importance_text'] as String?,
      );

  static IngredientsStruct? maybeFromMap(dynamic data) => data is Map
      ? IngredientsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'food_id': _foodId,
        'name': _name,
        'amount': _amount,
        'sort_order': _sortOrder,
        'food_name': _foodName,
        'food_imp_value': _foodImpValue,
        'prep': _prep,
        'unit': _unit,
        'user_importance_val': _userImportanceVal,
        'user_importance_text': _userImportanceText,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'food_id': serializeParam(
          _foodId,
          ParamType.int,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'amount': serializeParam(
          _amount,
          ParamType.String,
        ),
        'sort_order': serializeParam(
          _sortOrder,
          ParamType.int,
        ),
        'food_name': serializeParam(
          _foodName,
          ParamType.String,
        ),
        'food_imp_value': serializeParam(
          _foodImpValue,
          ParamType.String,
        ),
        'prep': serializeParam(
          _prep,
          ParamType.String,
        ),
        'unit': serializeParam(
          _unit,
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
      }.withoutNulls;

  static IngredientsStruct fromSerializableMap(Map<String, dynamic> data) =>
      IngredientsStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        foodId: deserializeParam(
          data['food_id'],
          ParamType.int,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        amount: deserializeParam(
          data['amount'],
          ParamType.String,
          false,
        ),
        sortOrder: deserializeParam(
          data['sort_order'],
          ParamType.int,
          false,
        ),
        foodName: deserializeParam(
          data['food_name'],
          ParamType.String,
          false,
        ),
        foodImpValue: deserializeParam(
          data['food_imp_value'],
          ParamType.String,
          false,
        ),
        prep: deserializeParam(
          data['prep'],
          ParamType.String,
          false,
        ),
        unit: deserializeParam(
          data['unit'],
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
      );

  @override
  String toString() => 'IngredientsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is IngredientsStruct &&
        id == other.id &&
        foodId == other.foodId &&
        name == other.name &&
        amount == other.amount &&
        sortOrder == other.sortOrder &&
        foodName == other.foodName &&
        foodImpValue == other.foodImpValue &&
        prep == other.prep &&
        unit == other.unit &&
        userImportanceVal == other.userImportanceVal &&
        userImportanceText == other.userImportanceText;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        foodId,
        name,
        amount,
        sortOrder,
        foodName,
        foodImpValue,
        prep,
        unit,
        userImportanceVal,
        userImportanceText
      ]);
}

IngredientsStruct createIngredientsStruct({
  int? id,
  int? foodId,
  String? name,
  String? amount,
  int? sortOrder,
  String? foodName,
  String? foodImpValue,
  String? prep,
  String? unit,
  int? userImportanceVal,
  String? userImportanceText,
}) =>
    IngredientsStruct(
      id: id,
      foodId: foodId,
      name: name,
      amount: amount,
      sortOrder: sortOrder,
      foodName: foodName,
      foodImpValue: foodImpValue,
      prep: prep,
      unit: unit,
      userImportanceVal: userImportanceVal,
      userImportanceText: userImportanceText,
    );

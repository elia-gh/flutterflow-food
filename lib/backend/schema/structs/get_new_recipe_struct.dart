// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GetNewRecipeStruct extends BaseStruct {
  GetNewRecipeStruct({
    int? id,
    String? plannerDate,
    String? mealName,
    String? mealNameBackend,
  })  : _id = id,
        _plannerDate = plannerDate,
        _mealName = mealName,
        _mealNameBackend = mealNameBackend;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "planner_date" field.
  String? _plannerDate;
  String get plannerDate => _plannerDate ?? '';
  set plannerDate(String? val) => _plannerDate = val;

  bool hasPlannerDate() => _plannerDate != null;

  // "meal_name" field.
  String? _mealName;
  String get mealName => _mealName ?? '';
  set mealName(String? val) => _mealName = val;

  bool hasMealName() => _mealName != null;

  // "meal_name_backend" field.
  String? _mealNameBackend;
  String get mealNameBackend => _mealNameBackend ?? '';
  set mealNameBackend(String? val) => _mealNameBackend = val;

  bool hasMealNameBackend() => _mealNameBackend != null;

  static GetNewRecipeStruct fromMap(Map<String, dynamic> data) =>
      GetNewRecipeStruct(
        id: castToType<int>(data['id']),
        plannerDate: data['planner_date'] as String?,
        mealName: data['meal_name'] as String?,
        mealNameBackend: data['meal_name_backend'] as String?,
      );

  static GetNewRecipeStruct? maybeFromMap(dynamic data) => data is Map
      ? GetNewRecipeStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'planner_date': _plannerDate,
        'meal_name': _mealName,
        'meal_name_backend': _mealNameBackend,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'planner_date': serializeParam(
          _plannerDate,
          ParamType.String,
        ),
        'meal_name': serializeParam(
          _mealName,
          ParamType.String,
        ),
        'meal_name_backend': serializeParam(
          _mealNameBackend,
          ParamType.String,
        ),
      }.withoutNulls;

  static GetNewRecipeStruct fromSerializableMap(Map<String, dynamic> data) =>
      GetNewRecipeStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        plannerDate: deserializeParam(
          data['planner_date'],
          ParamType.String,
          false,
        ),
        mealName: deserializeParam(
          data['meal_name'],
          ParamType.String,
          false,
        ),
        mealNameBackend: deserializeParam(
          data['meal_name_backend'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'GetNewRecipeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is GetNewRecipeStruct &&
        id == other.id &&
        plannerDate == other.plannerDate &&
        mealName == other.mealName &&
        mealNameBackend == other.mealNameBackend;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, plannerDate, mealName, mealNameBackend]);
}

GetNewRecipeStruct createGetNewRecipeStruct({
  int? id,
  String? plannerDate,
  String? mealName,
  String? mealNameBackend,
}) =>
    GetNewRecipeStruct(
      id: id,
      plannerDate: plannerDate,
      mealName: mealName,
      mealNameBackend: mealNameBackend,
    );

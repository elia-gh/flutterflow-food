// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SavedMealStruct extends BaseStruct {
  SavedMealStruct({
    int? id,
    String? name,
    String? carbs,
    String? fat,
    String? protein,
    int? cals,
  })  : _id = id,
        _name = name,
        _carbs = carbs,
        _fat = fat,
        _protein = protein,
        _cals = cals;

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

  // "carbs" field.
  String? _carbs;
  String get carbs => _carbs ?? '';
  set carbs(String? val) => _carbs = val;

  bool hasCarbs() => _carbs != null;

  // "fat" field.
  String? _fat;
  String get fat => _fat ?? '';
  set fat(String? val) => _fat = val;

  bool hasFat() => _fat != null;

  // "protein" field.
  String? _protein;
  String get protein => _protein ?? '';
  set protein(String? val) => _protein = val;

  bool hasProtein() => _protein != null;

  // "cals" field.
  int? _cals;
  int get cals => _cals ?? 0;
  set cals(int? val) => _cals = val;

  void incrementCals(int amount) => cals = cals + amount;

  bool hasCals() => _cals != null;

  static SavedMealStruct fromMap(Map<String, dynamic> data) => SavedMealStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        carbs: data['carbs'] as String?,
        fat: data['fat'] as String?,
        protein: data['protein'] as String?,
        cals: castToType<int>(data['cals']),
      );

  static SavedMealStruct? maybeFromMap(dynamic data) => data is Map
      ? SavedMealStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'carbs': _carbs,
        'fat': _fat,
        'protein': _protein,
        'cals': _cals,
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
        'carbs': serializeParam(
          _carbs,
          ParamType.String,
        ),
        'fat': serializeParam(
          _fat,
          ParamType.String,
        ),
        'protein': serializeParam(
          _protein,
          ParamType.String,
        ),
        'cals': serializeParam(
          _cals,
          ParamType.int,
        ),
      }.withoutNulls;

  static SavedMealStruct fromSerializableMap(Map<String, dynamic> data) =>
      SavedMealStruct(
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
        carbs: deserializeParam(
          data['carbs'],
          ParamType.String,
          false,
        ),
        fat: deserializeParam(
          data['fat'],
          ParamType.String,
          false,
        ),
        protein: deserializeParam(
          data['protein'],
          ParamType.String,
          false,
        ),
        cals: deserializeParam(
          data['cals'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'SavedMealStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is SavedMealStruct &&
        id == other.id &&
        name == other.name &&
        carbs == other.carbs &&
        fat == other.fat &&
        protein == other.protein &&
        cals == other.cals;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, name, carbs, fat, protein, cals]);
}

SavedMealStruct createSavedMealStruct({
  int? id,
  String? name,
  String? carbs,
  String? fat,
  String? protein,
  int? cals,
}) =>
    SavedMealStruct(
      id: id,
      name: name,
      carbs: carbs,
      fat: fat,
      protein: protein,
      cals: cals,
    );

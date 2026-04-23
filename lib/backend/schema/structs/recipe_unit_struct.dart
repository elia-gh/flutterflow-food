// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RecipeUnitStruct extends BaseStruct {
  RecipeUnitStruct({
    int? id,
    String? name,
    String? abbr,
  })  : _id = id,
        _name = name,
        _abbr = abbr;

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

  // "abbr" field.
  String? _abbr;
  String get abbr => _abbr ?? '';
  set abbr(String? val) => _abbr = val;

  bool hasAbbr() => _abbr != null;

  static RecipeUnitStruct fromMap(Map<String, dynamic> data) =>
      RecipeUnitStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        abbr: data['abbr'] as String?,
      );

  static RecipeUnitStruct? maybeFromMap(dynamic data) => data is Map
      ? RecipeUnitStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'abbr': _abbr,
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
        'abbr': serializeParam(
          _abbr,
          ParamType.String,
        ),
      }.withoutNulls;

  static RecipeUnitStruct fromSerializableMap(Map<String, dynamic> data) =>
      RecipeUnitStruct(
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
        abbr: deserializeParam(
          data['abbr'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'RecipeUnitStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RecipeUnitStruct &&
        id == other.id &&
        name == other.name &&
        abbr == other.abbr;
  }

  @override
  int get hashCode => const ListEquality().hash([id, name, abbr]);
}

RecipeUnitStruct createRecipeUnitStruct({
  int? id,
  String? name,
  String? abbr,
}) =>
    RecipeUnitStruct(
      id: id,
      name: name,
      abbr: abbr,
    );

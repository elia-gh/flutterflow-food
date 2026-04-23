// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodUnitsStruct extends BaseStruct {
  FoodUnitsStruct({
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

  static FoodUnitsStruct fromMap(Map<String, dynamic> data) => FoodUnitsStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        abbr: data['abbr'] as String?,
      );

  static FoodUnitsStruct? maybeFromMap(dynamic data) => data is Map
      ? FoodUnitsStruct.fromMap(data.cast<String, dynamic>())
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

  static FoodUnitsStruct fromSerializableMap(Map<String, dynamic> data) =>
      FoodUnitsStruct(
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
  String toString() => 'FoodUnitsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodUnitsStruct &&
        id == other.id &&
        name == other.name &&
        abbr == other.abbr;
  }

  @override
  int get hashCode => const ListEquality().hash([id, name, abbr]);
}

FoodUnitsStruct createFoodUnitsStruct({
  int? id,
  String? name,
  String? abbr,
}) =>
    FoodUnitsStruct(
      id: id,
      name: name,
      abbr: abbr,
    );

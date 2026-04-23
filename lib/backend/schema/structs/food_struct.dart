// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodStruct extends BaseStruct {
  FoodStruct({
    int? id,
    String? name,
    String? otherName,
  })  : _id = id,
        _name = name,
        _otherName = otherName;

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

  // "other_name" field.
  String? _otherName;
  String get otherName => _otherName ?? '';
  set otherName(String? val) => _otherName = val;

  bool hasOtherName() => _otherName != null;

  static FoodStruct fromMap(Map<String, dynamic> data) => FoodStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        otherName: data['other_name'] as String?,
      );

  static FoodStruct? maybeFromMap(dynamic data) =>
      data is Map ? FoodStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'other_name': _otherName,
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
        'other_name': serializeParam(
          _otherName,
          ParamType.String,
        ),
      }.withoutNulls;

  static FoodStruct fromSerializableMap(Map<String, dynamic> data) =>
      FoodStruct(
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
        otherName: deserializeParam(
          data['other_name'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'FoodStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodStruct &&
        id == other.id &&
        name == other.name &&
        otherName == other.otherName;
  }

  @override
  int get hashCode => const ListEquality().hash([id, name, otherName]);
}

FoodStruct createFoodStruct({
  int? id,
  String? name,
  String? otherName,
}) =>
    FoodStruct(
      id: id,
      name: name,
      otherName: otherName,
    );

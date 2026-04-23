// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PrepStruct extends BaseStruct {
  PrepStruct({
    int? id,
    String? name,
  })  : _id = id,
        _name = name;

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

  static PrepStruct fromMap(Map<String, dynamic> data) => PrepStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
      );

  static PrepStruct? maybeFromMap(dynamic data) =>
      data is Map ? PrepStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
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
      }.withoutNulls;

  static PrepStruct fromSerializableMap(Map<String, dynamic> data) =>
      PrepStruct(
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
      );

  @override
  String toString() => 'PrepStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PrepStruct && id == other.id && name == other.name;
  }

  @override
  int get hashCode => const ListEquality().hash([id, name]);
}

PrepStruct createPrepStruct({
  int? id,
  String? name,
}) =>
    PrepStruct(
      id: id,
      name: name,
    );

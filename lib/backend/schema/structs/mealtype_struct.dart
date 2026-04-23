// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MealtypeStruct extends BaseStruct {
  MealtypeStruct({
    int? id,
    String? name,
    int? sortOrder,
    bool? isSnack,
    bool? include,
  })  : _id = id,
        _name = name,
        _sortOrder = sortOrder,
        _isSnack = isSnack,
        _include = include;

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

  // "sort_order" field.
  int? _sortOrder;
  int get sortOrder => _sortOrder ?? 0;
  set sortOrder(int? val) => _sortOrder = val;

  void incrementSortOrder(int amount) => sortOrder = sortOrder + amount;

  bool hasSortOrder() => _sortOrder != null;

  // "is_snack" field.
  bool? _isSnack;
  bool get isSnack => _isSnack ?? false;
  set isSnack(bool? val) => _isSnack = val;

  bool hasIsSnack() => _isSnack != null;

  // "include" field.
  bool? _include;
  bool get include => _include ?? false;
  set include(bool? val) => _include = val;

  bool hasInclude() => _include != null;

  static MealtypeStruct fromMap(Map<String, dynamic> data) => MealtypeStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        sortOrder: castToType<int>(data['sort_order']),
        isSnack: data['is_snack'] as bool?,
        include: data['include'] as bool?,
      );

  static MealtypeStruct? maybeFromMap(dynamic data) =>
      data is Map ? MealtypeStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'sort_order': _sortOrder,
        'is_snack': _isSnack,
        'include': _include,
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
        'sort_order': serializeParam(
          _sortOrder,
          ParamType.int,
        ),
        'is_snack': serializeParam(
          _isSnack,
          ParamType.bool,
        ),
        'include': serializeParam(
          _include,
          ParamType.bool,
        ),
      }.withoutNulls;

  static MealtypeStruct fromSerializableMap(Map<String, dynamic> data) =>
      MealtypeStruct(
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
        sortOrder: deserializeParam(
          data['sort_order'],
          ParamType.int,
          false,
        ),
        isSnack: deserializeParam(
          data['is_snack'],
          ParamType.bool,
          false,
        ),
        include: deserializeParam(
          data['include'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'MealtypeStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is MealtypeStruct &&
        id == other.id &&
        name == other.name &&
        sortOrder == other.sortOrder &&
        isSnack == other.isSnack &&
        include == other.include;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, name, sortOrder, isSnack, include]);
}

MealtypeStruct createMealtypeStruct({
  int? id,
  String? name,
  int? sortOrder,
  bool? isSnack,
  bool? include,
}) =>
    MealtypeStruct(
      id: id,
      name: name,
      sortOrder: sortOrder,
      isSnack: isSnack,
      include: include,
    );

// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class WeightsStruct extends BaseStruct {
  WeightsStruct({
    int? unitId,
    String? name,
    String? grams,
    String? ml,
  })  : _unitId = unitId,
        _name = name,
        _grams = grams,
        _ml = ml;

  // "unit_id" field.
  int? _unitId;
  int get unitId => _unitId ?? 0;
  set unitId(int? val) => _unitId = val;

  void incrementUnitId(int amount) => unitId = unitId + amount;

  bool hasUnitId() => _unitId != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "grams" field.
  String? _grams;
  String get grams => _grams ?? '';
  set grams(String? val) => _grams = val;

  bool hasGrams() => _grams != null;

  // "ml" field.
  String? _ml;
  String get ml => _ml ?? '';
  set ml(String? val) => _ml = val;

  bool hasMl() => _ml != null;

  static WeightsStruct fromMap(Map<String, dynamic> data) => WeightsStruct(
        unitId: castToType<int>(data['unit_id']),
        name: data['name'] as String?,
        grams: data['grams'] as String?,
        ml: data['ml'] as String?,
      );

  static WeightsStruct? maybeFromMap(dynamic data) =>
      data is Map ? WeightsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'unit_id': _unitId,
        'name': _name,
        'grams': _grams,
        'ml': _ml,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'unit_id': serializeParam(
          _unitId,
          ParamType.int,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'grams': serializeParam(
          _grams,
          ParamType.String,
        ),
        'ml': serializeParam(
          _ml,
          ParamType.String,
        ),
      }.withoutNulls;

  static WeightsStruct fromSerializableMap(Map<String, dynamic> data) =>
      WeightsStruct(
        unitId: deserializeParam(
          data['unit_id'],
          ParamType.int,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        grams: deserializeParam(
          data['grams'],
          ParamType.String,
          false,
        ),
        ml: deserializeParam(
          data['ml'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'WeightsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is WeightsStruct &&
        unitId == other.unitId &&
        name == other.name &&
        grams == other.grams &&
        ml == other.ml;
  }

  @override
  int get hashCode => const ListEquality().hash([unitId, name, grams, ml]);
}

WeightsStruct createWeightsStruct({
  int? unitId,
  String? name,
  String? grams,
  String? ml,
}) =>
    WeightsStruct(
      unitId: unitId,
      name: name,
      grams: grams,
      ml: ml,
    );

// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CategoryStruct extends BaseStruct {
  CategoryStruct({
    String? name,
    String? unitAmount,
  })  : _name = name,
        _unitAmount = unitAmount;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "unit_amount" field.
  String? _unitAmount;
  String get unitAmount => _unitAmount ?? '';
  set unitAmount(String? val) => _unitAmount = val;

  bool hasUnitAmount() => _unitAmount != null;

  static CategoryStruct fromMap(Map<String, dynamic> data) => CategoryStruct(
        name: data['name'] as String?,
        unitAmount: data['unit_amount'] as String?,
      );

  static CategoryStruct? maybeFromMap(dynamic data) =>
      data is Map ? CategoryStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'unit_amount': _unitAmount,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'unit_amount': serializeParam(
          _unitAmount,
          ParamType.String,
        ),
      }.withoutNulls;

  static CategoryStruct fromSerializableMap(Map<String, dynamic> data) =>
      CategoryStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        unitAmount: deserializeParam(
          data['unit_amount'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CategoryStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CategoryStruct &&
        name == other.name &&
        unitAmount == other.unitAmount;
  }

  @override
  int get hashCode => const ListEquality().hash([name, unitAmount]);
}

CategoryStruct createCategoryStruct({
  String? name,
  String? unitAmount,
}) =>
    CategoryStruct(
      name: name,
      unitAmount: unitAmount,
    );

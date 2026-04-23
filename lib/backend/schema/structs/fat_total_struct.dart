// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FatTotalStruct extends BaseStruct {
  FatTotalStruct({
    String? fatTotal,
    String? fatSaturated,
    String? fatMonosat,
    String? fatPolysat,
    String? fatOmega3,
    String? fatOmega6,
    String? fatOmega9,
  })  : _fatTotal = fatTotal,
        _fatSaturated = fatSaturated,
        _fatMonosat = fatMonosat,
        _fatPolysat = fatPolysat,
        _fatOmega3 = fatOmega3,
        _fatOmega6 = fatOmega6,
        _fatOmega9 = fatOmega9;

  // "fat_total" field.
  String? _fatTotal;
  String get fatTotal => _fatTotal ?? '';
  set fatTotal(String? val) => _fatTotal = val;

  bool hasFatTotal() => _fatTotal != null;

  // "fat_saturated" field.
  String? _fatSaturated;
  String get fatSaturated => _fatSaturated ?? '';
  set fatSaturated(String? val) => _fatSaturated = val;

  bool hasFatSaturated() => _fatSaturated != null;

  // "fat_monosat" field.
  String? _fatMonosat;
  String get fatMonosat => _fatMonosat ?? '';
  set fatMonosat(String? val) => _fatMonosat = val;

  bool hasFatMonosat() => _fatMonosat != null;

  // "fat_polysat" field.
  String? _fatPolysat;
  String get fatPolysat => _fatPolysat ?? '';
  set fatPolysat(String? val) => _fatPolysat = val;

  bool hasFatPolysat() => _fatPolysat != null;

  // "fat_omega3" field.
  String? _fatOmega3;
  String get fatOmega3 => _fatOmega3 ?? '';
  set fatOmega3(String? val) => _fatOmega3 = val;

  bool hasFatOmega3() => _fatOmega3 != null;

  // "fat_omega6" field.
  String? _fatOmega6;
  String get fatOmega6 => _fatOmega6 ?? '';
  set fatOmega6(String? val) => _fatOmega6 = val;

  bool hasFatOmega6() => _fatOmega6 != null;

  // "fat_omega9" field.
  String? _fatOmega9;
  String get fatOmega9 => _fatOmega9 ?? '';
  set fatOmega9(String? val) => _fatOmega9 = val;

  bool hasFatOmega9() => _fatOmega9 != null;

  static FatTotalStruct fromMap(Map<String, dynamic> data) => FatTotalStruct(
        fatTotal: data['fat_total'] as String?,
        fatSaturated: data['fat_saturated'] as String?,
        fatMonosat: data['fat_monosat'] as String?,
        fatPolysat: data['fat_polysat'] as String?,
        fatOmega3: data['fat_omega3'] as String?,
        fatOmega6: data['fat_omega6'] as String?,
        fatOmega9: data['fat_omega9'] as String?,
      );

  static FatTotalStruct? maybeFromMap(dynamic data) =>
      data is Map ? FatTotalStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'fat_total': _fatTotal,
        'fat_saturated': _fatSaturated,
        'fat_monosat': _fatMonosat,
        'fat_polysat': _fatPolysat,
        'fat_omega3': _fatOmega3,
        'fat_omega6': _fatOmega6,
        'fat_omega9': _fatOmega9,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'fat_total': serializeParam(
          _fatTotal,
          ParamType.String,
        ),
        'fat_saturated': serializeParam(
          _fatSaturated,
          ParamType.String,
        ),
        'fat_monosat': serializeParam(
          _fatMonosat,
          ParamType.String,
        ),
        'fat_polysat': serializeParam(
          _fatPolysat,
          ParamType.String,
        ),
        'fat_omega3': serializeParam(
          _fatOmega3,
          ParamType.String,
        ),
        'fat_omega6': serializeParam(
          _fatOmega6,
          ParamType.String,
        ),
        'fat_omega9': serializeParam(
          _fatOmega9,
          ParamType.String,
        ),
      }.withoutNulls;

  static FatTotalStruct fromSerializableMap(Map<String, dynamic> data) =>
      FatTotalStruct(
        fatTotal: deserializeParam(
          data['fat_total'],
          ParamType.String,
          false,
        ),
        fatSaturated: deserializeParam(
          data['fat_saturated'],
          ParamType.String,
          false,
        ),
        fatMonosat: deserializeParam(
          data['fat_monosat'],
          ParamType.String,
          false,
        ),
        fatPolysat: deserializeParam(
          data['fat_polysat'],
          ParamType.String,
          false,
        ),
        fatOmega3: deserializeParam(
          data['fat_omega3'],
          ParamType.String,
          false,
        ),
        fatOmega6: deserializeParam(
          data['fat_omega6'],
          ParamType.String,
          false,
        ),
        fatOmega9: deserializeParam(
          data['fat_omega9'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'FatTotalStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FatTotalStruct &&
        fatTotal == other.fatTotal &&
        fatSaturated == other.fatSaturated &&
        fatMonosat == other.fatMonosat &&
        fatPolysat == other.fatPolysat &&
        fatOmega3 == other.fatOmega3 &&
        fatOmega6 == other.fatOmega6 &&
        fatOmega9 == other.fatOmega9;
  }

  @override
  int get hashCode => const ListEquality().hash([
        fatTotal,
        fatSaturated,
        fatMonosat,
        fatPolysat,
        fatOmega3,
        fatOmega6,
        fatOmega9
      ]);
}

FatTotalStruct createFatTotalStruct({
  String? fatTotal,
  String? fatSaturated,
  String? fatMonosat,
  String? fatPolysat,
  String? fatOmega3,
  String? fatOmega6,
  String? fatOmega9,
}) =>
    FatTotalStruct(
      fatTotal: fatTotal,
      fatSaturated: fatSaturated,
      fatMonosat: fatMonosat,
      fatPolysat: fatPolysat,
      fatOmega3: fatOmega3,
      fatOmega6: fatOmega6,
      fatOmega9: fatOmega9,
    );

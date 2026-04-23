// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChronobiologyStruct extends BaseStruct {
  ChronobiologyStruct({
    int? hourIndex,
  }) : _hourIndex = hourIndex;

  // "hour_index" field.
  int? _hourIndex;
  int get hourIndex => _hourIndex ?? 0;
  set hourIndex(int? val) => _hourIndex = val;

  void incrementHourIndex(int amount) => hourIndex = hourIndex + amount;

  bool hasHourIndex() => _hourIndex != null;

  static ChronobiologyStruct fromMap(Map<String, dynamic> data) =>
      ChronobiologyStruct(
        hourIndex: castToType<int>(data['hour_index']),
      );

  static ChronobiologyStruct? maybeFromMap(dynamic data) => data is Map
      ? ChronobiologyStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'hour_index': _hourIndex,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'hour_index': serializeParam(
          _hourIndex,
          ParamType.int,
        ),
      }.withoutNulls;

  static ChronobiologyStruct fromSerializableMap(Map<String, dynamic> data) =>
      ChronobiologyStruct(
        hourIndex: deserializeParam(
          data['hour_index'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ChronobiologyStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ChronobiologyStruct && hourIndex == other.hourIndex;
  }

  @override
  int get hashCode => const ListEquality().hash([hourIndex]);
}

ChronobiologyStruct createChronobiologyStruct({
  int? hourIndex,
}) =>
    ChronobiologyStruct(
      hourIndex: hourIndex,
    );

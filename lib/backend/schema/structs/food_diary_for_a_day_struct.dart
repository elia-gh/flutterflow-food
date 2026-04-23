// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodDiaryForADayStruct extends BaseStruct {
  FoodDiaryForADayStruct({
    int? id,
    String? entryDate,
    String? timeConsumed,
  })  : _id = id,
        _entryDate = entryDate,
        _timeConsumed = timeConsumed;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "entry_date" field.
  String? _entryDate;
  String get entryDate => _entryDate ?? '';
  set entryDate(String? val) => _entryDate = val;

  bool hasEntryDate() => _entryDate != null;

  // "time_consumed" field.
  String? _timeConsumed;
  String get timeConsumed => _timeConsumed ?? '';
  set timeConsumed(String? val) => _timeConsumed = val;

  bool hasTimeConsumed() => _timeConsumed != null;

  static FoodDiaryForADayStruct fromMap(Map<String, dynamic> data) =>
      FoodDiaryForADayStruct(
        id: castToType<int>(data['id']),
        entryDate: data['entry_date'] as String?,
        timeConsumed: data['time_consumed'] as String?,
      );

  static FoodDiaryForADayStruct? maybeFromMap(dynamic data) => data is Map
      ? FoodDiaryForADayStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'entry_date': _entryDate,
        'time_consumed': _timeConsumed,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'entry_date': serializeParam(
          _entryDate,
          ParamType.String,
        ),
        'time_consumed': serializeParam(
          _timeConsumed,
          ParamType.String,
        ),
      }.withoutNulls;

  static FoodDiaryForADayStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      FoodDiaryForADayStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        entryDate: deserializeParam(
          data['entry_date'],
          ParamType.String,
          false,
        ),
        timeConsumed: deserializeParam(
          data['time_consumed'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'FoodDiaryForADayStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodDiaryForADayStruct &&
        id == other.id &&
        entryDate == other.entryDate &&
        timeConsumed == other.timeConsumed;
  }

  @override
  int get hashCode => const ListEquality().hash([id, entryDate, timeConsumed]);
}

FoodDiaryForADayStruct createFoodDiaryForADayStruct({
  int? id,
  String? entryDate,
  String? timeConsumed,
}) =>
    FoodDiaryForADayStruct(
      id: id,
      entryDate: entryDate,
      timeConsumed: timeConsumed,
    );

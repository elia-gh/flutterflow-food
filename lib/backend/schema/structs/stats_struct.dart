// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class StatsStruct extends BaseStruct {
  StatsStruct({
    String? amount,
    String? type,
    String? percent,
  })  : _amount = amount,
        _type = type,
        _percent = percent;

  // "amount" field.
  String? _amount;
  String get amount => _amount ?? '';
  set amount(String? val) => _amount = val;

  bool hasAmount() => _amount != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  // "percent" field.
  String? _percent;
  String get percent => _percent ?? '';
  set percent(String? val) => _percent = val;

  bool hasPercent() => _percent != null;

  static StatsStruct fromMap(Map<String, dynamic> data) => StatsStruct(
        amount: data['amount'] as String?,
        type: data['type'] as String?,
        percent: data['percent'] as String?,
      );

  static StatsStruct? maybeFromMap(dynamic data) =>
      data is Map ? StatsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'amount': _amount,
        'type': _type,
        'percent': _percent,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'amount': serializeParam(
          _amount,
          ParamType.String,
        ),
        'type': serializeParam(
          _type,
          ParamType.String,
        ),
        'percent': serializeParam(
          _percent,
          ParamType.String,
        ),
      }.withoutNulls;

  static StatsStruct fromSerializableMap(Map<String, dynamic> data) =>
      StatsStruct(
        amount: deserializeParam(
          data['amount'],
          ParamType.String,
          false,
        ),
        type: deserializeParam(
          data['type'],
          ParamType.String,
          false,
        ),
        percent: deserializeParam(
          data['percent'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'StatsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is StatsStruct &&
        amount == other.amount &&
        type == other.type &&
        percent == other.percent;
  }

  @override
  int get hashCode => const ListEquality().hash([amount, type, percent]);
}

StatsStruct createStatsStruct({
  String? amount,
  String? type,
  String? percent,
}) =>
    StatsStruct(
      amount: amount,
      type: type,
      percent: percent,
    );

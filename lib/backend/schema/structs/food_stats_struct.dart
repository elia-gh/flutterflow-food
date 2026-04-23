// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodStatsStruct extends BaseStruct {
  FoodStatsStruct({
    int? frgrp21,
    String? date,
    int? frgrp54,
    int? frgrpAvoid,
  })  : _frgrp21 = frgrp21,
        _date = date,
        _frgrp54 = frgrp54,
        _frgrpAvoid = frgrpAvoid;

  // "frgrp_21" field.
  int? _frgrp21;
  int get frgrp21 => _frgrp21 ?? 0;
  set frgrp21(int? val) => _frgrp21 = val;

  void incrementFrgrp21(int amount) => frgrp21 = frgrp21 + amount;

  bool hasFrgrp21() => _frgrp21 != null;

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  set date(String? val) => _date = val;

  bool hasDate() => _date != null;

  // "frgrp_54" field.
  int? _frgrp54;
  int get frgrp54 => _frgrp54 ?? 0;
  set frgrp54(int? val) => _frgrp54 = val;

  void incrementFrgrp54(int amount) => frgrp54 = frgrp54 + amount;

  bool hasFrgrp54() => _frgrp54 != null;

  // "frgrp_avoid" field.
  int? _frgrpAvoid;
  int get frgrpAvoid => _frgrpAvoid ?? 0;
  set frgrpAvoid(int? val) => _frgrpAvoid = val;

  void incrementFrgrpAvoid(int amount) => frgrpAvoid = frgrpAvoid + amount;

  bool hasFrgrpAvoid() => _frgrpAvoid != null;

  static FoodStatsStruct fromMap(Map<String, dynamic> data) => FoodStatsStruct(
        frgrp21: castToType<int>(data['frgrp_21']),
        date: data['date'] as String?,
        frgrp54: castToType<int>(data['frgrp_54']),
        frgrpAvoid: castToType<int>(data['frgrp_avoid']),
      );

  static FoodStatsStruct? maybeFromMap(dynamic data) => data is Map
      ? FoodStatsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'frgrp_21': _frgrp21,
        'date': _date,
        'frgrp_54': _frgrp54,
        'frgrp_avoid': _frgrpAvoid,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'frgrp_21': serializeParam(
          _frgrp21,
          ParamType.int,
        ),
        'date': serializeParam(
          _date,
          ParamType.String,
        ),
        'frgrp_54': serializeParam(
          _frgrp54,
          ParamType.int,
        ),
        'frgrp_avoid': serializeParam(
          _frgrpAvoid,
          ParamType.int,
        ),
      }.withoutNulls;

  static FoodStatsStruct fromSerializableMap(Map<String, dynamic> data) =>
      FoodStatsStruct(
        frgrp21: deserializeParam(
          data['frgrp_21'],
          ParamType.int,
          false,
        ),
        date: deserializeParam(
          data['date'],
          ParamType.String,
          false,
        ),
        frgrp54: deserializeParam(
          data['frgrp_54'],
          ParamType.int,
          false,
        ),
        frgrpAvoid: deserializeParam(
          data['frgrp_avoid'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'FoodStatsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodStatsStruct &&
        frgrp21 == other.frgrp21 &&
        date == other.date &&
        frgrp54 == other.frgrp54 &&
        frgrpAvoid == other.frgrpAvoid;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([frgrp21, date, frgrp54, frgrpAvoid]);
}

FoodStatsStruct createFoodStatsStruct({
  int? frgrp21,
  String? date,
  int? frgrp54,
  int? frgrpAvoid,
}) =>
    FoodStatsStruct(
      frgrp21: frgrp21,
      date: date,
      frgrp54: frgrp54,
      frgrpAvoid: frgrpAvoid,
    );

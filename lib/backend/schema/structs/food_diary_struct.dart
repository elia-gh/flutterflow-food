// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodDiaryStruct extends BaseStruct {
  FoodDiaryStruct({
    int? id,
    String? amount,
    int? cals,
  })  : _id = id,
        _amount = amount,
        _cals = cals;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "amount" field.
  String? _amount;
  String get amount => _amount ?? '';
  set amount(String? val) => _amount = val;

  bool hasAmount() => _amount != null;

  // "cals" field.
  int? _cals;
  int get cals => _cals ?? 0;
  set cals(int? val) => _cals = val;

  void incrementCals(int amount) => cals = cals + amount;

  bool hasCals() => _cals != null;

  static FoodDiaryStruct fromMap(Map<String, dynamic> data) => FoodDiaryStruct(
        id: castToType<int>(data['id']),
        amount: data['amount'] as String?,
        cals: castToType<int>(data['cals']),
      );

  static FoodDiaryStruct? maybeFromMap(dynamic data) => data is Map
      ? FoodDiaryStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'amount': _amount,
        'cals': _cals,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'amount': serializeParam(
          _amount,
          ParamType.String,
        ),
        'cals': serializeParam(
          _cals,
          ParamType.int,
        ),
      }.withoutNulls;

  static FoodDiaryStruct fromSerializableMap(Map<String, dynamic> data) =>
      FoodDiaryStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        amount: deserializeParam(
          data['amount'],
          ParamType.String,
          false,
        ),
        cals: deserializeParam(
          data['cals'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'FoodDiaryStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodDiaryStruct &&
        id == other.id &&
        amount == other.amount &&
        cals == other.cals;
  }

  @override
  int get hashCode => const ListEquality().hash([id, amount, cals]);
}

FoodDiaryStruct createFoodDiaryStruct({
  int? id,
  String? amount,
  int? cals,
}) =>
    FoodDiaryStruct(
      id: id,
      amount: amount,
      cals: cals,
    );

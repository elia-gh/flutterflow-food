// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodsStruct extends BaseStruct {
  FoodsStruct({
    int? id,
    String? amount,
    String? fat,
    String? carbs,
    String? protein,
    int? cals,
    int? sortOrder,
  })  : _id = id,
        _amount = amount,
        _fat = fat,
        _carbs = carbs,
        _protein = protein,
        _cals = cals,
        _sortOrder = sortOrder;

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

  // "fat" field.
  String? _fat;
  String get fat => _fat ?? '';
  set fat(String? val) => _fat = val;

  bool hasFat() => _fat != null;

  // "carbs" field.
  String? _carbs;
  String get carbs => _carbs ?? '';
  set carbs(String? val) => _carbs = val;

  bool hasCarbs() => _carbs != null;

  // "protein" field.
  String? _protein;
  String get protein => _protein ?? '';
  set protein(String? val) => _protein = val;

  bool hasProtein() => _protein != null;

  // "cals" field.
  int? _cals;
  int get cals => _cals ?? 0;
  set cals(int? val) => _cals = val;

  void incrementCals(int amount) => cals = cals + amount;

  bool hasCals() => _cals != null;

  // "sort_order" field.
  int? _sortOrder;
  int get sortOrder => _sortOrder ?? 0;
  set sortOrder(int? val) => _sortOrder = val;

  void incrementSortOrder(int amount) => sortOrder = sortOrder + amount;

  bool hasSortOrder() => _sortOrder != null;

  static FoodsStruct fromMap(Map<String, dynamic> data) => FoodsStruct(
        id: castToType<int>(data['id']),
        amount: data['amount'] as String?,
        fat: data['fat'] as String?,
        carbs: data['carbs'] as String?,
        protein: data['protein'] as String?,
        cals: castToType<int>(data['cals']),
        sortOrder: castToType<int>(data['sort_order']),
      );

  static FoodsStruct? maybeFromMap(dynamic data) =>
      data is Map ? FoodsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'amount': _amount,
        'fat': _fat,
        'carbs': _carbs,
        'protein': _protein,
        'cals': _cals,
        'sort_order': _sortOrder,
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
        'fat': serializeParam(
          _fat,
          ParamType.String,
        ),
        'carbs': serializeParam(
          _carbs,
          ParamType.String,
        ),
        'protein': serializeParam(
          _protein,
          ParamType.String,
        ),
        'cals': serializeParam(
          _cals,
          ParamType.int,
        ),
        'sort_order': serializeParam(
          _sortOrder,
          ParamType.int,
        ),
      }.withoutNulls;

  static FoodsStruct fromSerializableMap(Map<String, dynamic> data) =>
      FoodsStruct(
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
        fat: deserializeParam(
          data['fat'],
          ParamType.String,
          false,
        ),
        carbs: deserializeParam(
          data['carbs'],
          ParamType.String,
          false,
        ),
        protein: deserializeParam(
          data['protein'],
          ParamType.String,
          false,
        ),
        cals: deserializeParam(
          data['cals'],
          ParamType.int,
          false,
        ),
        sortOrder: deserializeParam(
          data['sort_order'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'FoodsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodsStruct &&
        id == other.id &&
        amount == other.amount &&
        fat == other.fat &&
        carbs == other.carbs &&
        protein == other.protein &&
        cals == other.cals &&
        sortOrder == other.sortOrder;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, amount, fat, carbs, protein, cals, sortOrder]);
}

FoodsStruct createFoodsStruct({
  int? id,
  String? amount,
  String? fat,
  String? carbs,
  String? protein,
  int? cals,
  int? sortOrder,
}) =>
    FoodsStruct(
      id: id,
      amount: amount,
      fat: fat,
      carbs: carbs,
      protein: protein,
      cals: cals,
      sortOrder: sortOrder,
    );

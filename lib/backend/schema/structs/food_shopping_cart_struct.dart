// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodShoppingCartStruct extends BaseStruct {
  FoodShoppingCartStruct({
    int? id,
    int? foodId,
    int? isChecked,
    int? isDeleted,
    int? quantity,
    String? createdAt,
  })  : _id = id,
        _foodId = foodId,
        _isChecked = isChecked,
        _isDeleted = isDeleted,
        _quantity = quantity,
        _createdAt = createdAt;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "food_id" field.
  int? _foodId;
  int get foodId => _foodId ?? 0;
  set foodId(int? val) => _foodId = val;

  void incrementFoodId(int amount) => foodId = foodId + amount;

  bool hasFoodId() => _foodId != null;

  // "isChecked" field.
  int? _isChecked;
  int get isChecked => _isChecked ?? 0;
  set isChecked(int? val) => _isChecked = val;

  void incrementIsChecked(int amount) => isChecked = isChecked + amount;

  bool hasIsChecked() => _isChecked != null;

  // "isDeleted" field.
  int? _isDeleted;
  int get isDeleted => _isDeleted ?? 0;
  set isDeleted(int? val) => _isDeleted = val;

  void incrementIsDeleted(int amount) => isDeleted = isDeleted + amount;

  bool hasIsDeleted() => _isDeleted != null;

  // "quantity" field.
  int? _quantity;
  int get quantity => _quantity ?? 0;
  set quantity(int? val) => _quantity = val;

  void incrementQuantity(int amount) => quantity = quantity + amount;

  bool hasQuantity() => _quantity != null;

  // "created_at" field.
  String? _createdAt;
  String get createdAt => _createdAt ?? '';
  set createdAt(String? val) => _createdAt = val;

  bool hasCreatedAt() => _createdAt != null;

  static FoodShoppingCartStruct fromMap(Map<String, dynamic> data) =>
      FoodShoppingCartStruct(
        id: castToType<int>(data['id']),
        foodId: castToType<int>(data['food_id']),
        isChecked: castToType<int>(data['isChecked']),
        isDeleted: castToType<int>(data['isDeleted']),
        quantity: castToType<int>(data['quantity']),
        createdAt: data['created_at'] as String?,
      );

  static FoodShoppingCartStruct? maybeFromMap(dynamic data) => data is Map
      ? FoodShoppingCartStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'food_id': _foodId,
        'isChecked': _isChecked,
        'isDeleted': _isDeleted,
        'quantity': _quantity,
        'created_at': _createdAt,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'food_id': serializeParam(
          _foodId,
          ParamType.int,
        ),
        'isChecked': serializeParam(
          _isChecked,
          ParamType.int,
        ),
        'isDeleted': serializeParam(
          _isDeleted,
          ParamType.int,
        ),
        'quantity': serializeParam(
          _quantity,
          ParamType.int,
        ),
        'created_at': serializeParam(
          _createdAt,
          ParamType.String,
        ),
      }.withoutNulls;

  static FoodShoppingCartStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      FoodShoppingCartStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        foodId: deserializeParam(
          data['food_id'],
          ParamType.int,
          false,
        ),
        isChecked: deserializeParam(
          data['isChecked'],
          ParamType.int,
          false,
        ),
        isDeleted: deserializeParam(
          data['isDeleted'],
          ParamType.int,
          false,
        ),
        quantity: deserializeParam(
          data['quantity'],
          ParamType.int,
          false,
        ),
        createdAt: deserializeParam(
          data['created_at'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'FoodShoppingCartStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodShoppingCartStruct &&
        id == other.id &&
        foodId == other.foodId &&
        isChecked == other.isChecked &&
        isDeleted == other.isDeleted &&
        quantity == other.quantity &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, foodId, isChecked, isDeleted, quantity, createdAt]);
}

FoodShoppingCartStruct createFoodShoppingCartStruct({
  int? id,
  int? foodId,
  int? isChecked,
  int? isDeleted,
  int? quantity,
  String? createdAt,
}) =>
    FoodShoppingCartStruct(
      id: id,
      foodId: foodId,
      isChecked: isChecked,
      isDeleted: isDeleted,
      quantity: quantity,
      createdAt: createdAt,
    );

// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ShoppingBasketCategoryListStruct extends BaseStruct {
  ShoppingBasketCategoryListStruct({
    String? category,
    List<ShoppingBasketDataStruct>? shoppingBasketList,
  })  : _category = category,
        _shoppingBasketList = shoppingBasketList;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  set category(String? val) => _category = val;

  bool hasCategory() => _category != null;

  // "ShoppingBasketList" field.
  List<ShoppingBasketDataStruct>? _shoppingBasketList;
  List<ShoppingBasketDataStruct> get shoppingBasketList =>
      _shoppingBasketList ?? const [];
  set shoppingBasketList(List<ShoppingBasketDataStruct>? val) =>
      _shoppingBasketList = val;

  void updateShoppingBasketList(
      Function(List<ShoppingBasketDataStruct>) updateFn) {
    updateFn(_shoppingBasketList ??= []);
  }

  bool hasShoppingBasketList() => _shoppingBasketList != null;

  static ShoppingBasketCategoryListStruct fromMap(Map<String, dynamic> data) =>
      ShoppingBasketCategoryListStruct(
        category: data['category'] as String?,
        shoppingBasketList: getStructList(
          data['ShoppingBasketList'],
          ShoppingBasketDataStruct.fromMap,
        ),
      );

  static ShoppingBasketCategoryListStruct? maybeFromMap(dynamic data) => data
          is Map
      ? ShoppingBasketCategoryListStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'category': _category,
        'ShoppingBasketList':
            _shoppingBasketList?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'category': serializeParam(
          _category,
          ParamType.String,
        ),
        'ShoppingBasketList': serializeParam(
          _shoppingBasketList,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static ShoppingBasketCategoryListStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ShoppingBasketCategoryListStruct(
        category: deserializeParam(
          data['category'],
          ParamType.String,
          false,
        ),
        shoppingBasketList: deserializeStructParam<ShoppingBasketDataStruct>(
          data['ShoppingBasketList'],
          ParamType.DataStruct,
          true,
          structBuilder: ShoppingBasketDataStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'ShoppingBasketCategoryListStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ShoppingBasketCategoryListStruct &&
        category == other.category &&
        listEquality.equals(shoppingBasketList, other.shoppingBasketList);
  }

  @override
  int get hashCode => const ListEquality().hash([category, shoppingBasketList]);
}

ShoppingBasketCategoryListStruct createShoppingBasketCategoryListStruct({
  String? category,
}) =>
    ShoppingBasketCategoryListStruct(
      category: category,
    );

import '/flutter_flow/flutter_flow_util.dart';
import 'food_shopping_basket_component_widget.dart'
    show FoodShoppingBasketComponentWidget;
import 'package:whitelableapp_components_library_zjscap/cards/useful_tips_default/useful_tips_default_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:flutter/material.dart';

class FoodShoppingBasketComponentModel
    extends FlutterFlowModel<FoodShoppingBasketComponentWidget> {
  ///  Local state fields for this component.

  List<String> categoryList = [];
  void addToCategoryList(String item) => categoryList.add(item);
  void removeFromCategoryList(String item) => categoryList.remove(item);
  void removeAtIndexFromCategoryList(int index) => categoryList.removeAt(index);
  void insertAtIndexInCategoryList(int index, String item) =>
      categoryList.insert(index, item);
  void updateCategoryListAtIndex(int index, Function(String) updateFn) =>
      categoryList[index] = updateFn(categoryList[index]);

  List<dynamic> shoppingBasketListData = [];
  void addToShoppingBasketListData(dynamic item) =>
      shoppingBasketListData.add(item);
  void removeFromShoppingBasketListData(dynamic item) =>
      shoppingBasketListData.remove(item);
  void removeAtIndexFromShoppingBasketListData(int index) =>
      shoppingBasketListData.removeAt(index);
  void insertAtIndexInShoppingBasketListData(int index, dynamic item) =>
      shoppingBasketListData.insert(index, item);
  void updateShoppingBasketListDataAtIndex(
          int index, Function(dynamic) updateFn) =>
      shoppingBasketListData[index] = updateFn(shoppingBasketListData[index]);

  List<dynamic> finalTransformedBasketList = [];
  void addToFinalTransformedBasketList(dynamic item) =>
      finalTransformedBasketList.add(item);
  void removeFromFinalTransformedBasketList(dynamic item) =>
      finalTransformedBasketList.remove(item);
  void removeAtIndexFromFinalTransformedBasketList(int index) =>
      finalTransformedBasketList.removeAt(index);
  void insertAtIndexInFinalTransformedBasketList(int index, dynamic item) =>
      finalTransformedBasketList.insert(index, item);
  void updateFinalTransformedBasketListAtIndex(
          int index, Function(dynamic) updateFn) =>
      finalTransformedBasketList[index] =
          updateFn(finalTransformedBasketList[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for Checkbox widget.
  Map<dynamic, bool> checkboxValueMap = {};
  List<dynamic> get checkboxCheckedItems =>
      checkboxValueMap.entries.where((e) => e.value).map((e) => e.key).toList();

  // Model for useful_tips_default component.
  late whitelableapp_components_library_zjscap.UsefulTipsDefaultModel
      usefulTipsDefaultModel;

  @override
  void initState(BuildContext context) {
    usefulTipsDefaultModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .UsefulTipsDefaultModel());
  }

  @override
  void dispose() {
    usefulTipsDefaultModel.dispose();
  }
}

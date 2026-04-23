import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import 'food_diary_select_food_component_widget.dart'
    show FoodDiarySelectFoodComponentWidget;
import 'package:ff_commons/api_requests/api_paging_params.dart';
import 'package:whitelableapp_components_library_zjscap/cards/food_card/food_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/tabs/tab/tab_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class FoodDiarySelectFoodComponentModel
    extends FlutterFlowModel<FoodDiarySelectFoodComponentWidget> {
  ///  Local state fields for this component.

  List<String> tabList = ['All Food', 'Recipes', 'Saved Meals', 'Favorites'];
  void addToTabList(String item) => tabList.add(item);
  void removeFromTabList(String item) => tabList.remove(item);
  void removeAtIndexFromTabList(int index) => tabList.removeAt(index);
  void insertAtIndexInTabList(int index, String item) =>
      tabList.insert(index, item);
  void updateTabListAtIndex(int index, Function(String) updateFn) =>
      tabList[index] = updateFn(tabList[index]);

  List<dynamic> filterData = [];
  void addToFilterData(dynamic item) => filterData.add(item);
  void removeFromFilterData(dynamic item) => filterData.remove(item);
  void removeAtIndexFromFilterData(int index) => filterData.removeAt(index);
  void insertAtIndexInFilterData(int index, dynamic item) =>
      filterData.insert(index, item);
  void updateFilterDataAtIndex(int index, Function(dynamic) updateFn) =>
      filterData[index] = updateFn(filterData[index]);

  String selectedTab = 'All Food';

  List<dynamic> recipesData = [];
  void addToRecipesData(dynamic item) => recipesData.add(item);
  void removeFromRecipesData(dynamic item) => recipesData.remove(item);
  void removeAtIndexFromRecipesData(int index) => recipesData.removeAt(index);
  void insertAtIndexInRecipesData(int index, dynamic item) =>
      recipesData.insert(index, item);
  void updateRecipesDataAtIndex(int index, Function(dynamic) updateFn) =>
      recipesData[index] = updateFn(recipesData[index]);

  List<dynamic> foodComponentListData = [];
  void addToFoodComponentListData(dynamic item) =>
      foodComponentListData.add(item);
  void removeFromFoodComponentListData(dynamic item) =>
      foodComponentListData.remove(item);
  void removeAtIndexFromFoodComponentListData(int index) =>
      foodComponentListData.removeAt(index);
  void insertAtIndexInFoodComponentListData(int index, dynamic item) =>
      foodComponentListData.insert(index, item);
  void updateFoodComponentListDataAtIndex(
          int index, Function(dynamic) updateFn) =>
      foodComponentListData[index] = updateFn(foodComponentListData[index]);

  List<dynamic> savedMealsListData = [];
  void addToSavedMealsListData(dynamic item) => savedMealsListData.add(item);
  void removeFromSavedMealsListData(dynamic item) =>
      savedMealsListData.remove(item);
  void removeAtIndexFromSavedMealsListData(int index) =>
      savedMealsListData.removeAt(index);
  void insertAtIndexInSavedMealsListData(int index, dynamic item) =>
      savedMealsListData.insert(index, item);
  void updateSavedMealsListDataAtIndex(int index, Function(dynamic) updateFn) =>
      savedMealsListData[index] = updateFn(savedMealsListData[index]);

  int? trueStatus = 1;

  int? falseStatus = 0;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Get Recipe)] action in FoodDiarySelectFoodComponent widget.
  ApiCallResponse? getRecipesList;
  // Model for tab component.
  late whitelableapp_components_library_zjscap.TabModel tabModel;
  // State field(s) for ListView widget.

  PagingController<ApiPagingParams, dynamic>? listViewPagingController1;
  Function(ApiPagingParams nextPageMarker)? listViewApiCall1;

  // Models for food_card dynamic component.
  late whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels<
      whitelableapp_components_library_zjscap.FoodCardModel> foodCardModels1;
  // Models for recipe_card.
  late whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels<
      whitelableapp_components_library_zjscap.FoodCardModel> recipeCardModels1;
  // Models for recipe_card.
  late whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels<
      whitelableapp_components_library_zjscap.FoodCardModel> recipeCardModels2;
  // State field(s) for ListView widget.

  PagingController<ApiPagingParams, dynamic>? listViewPagingController4;
  Function(ApiPagingParams nextPageMarker)? listViewApiCall4;

  // Models for food_card dynamic component.
  late whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels<
      whitelableapp_components_library_zjscap.FoodCardModel> foodCardModels2;
  // Models for recipe_card.
  late whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels<
      whitelableapp_components_library_zjscap.FoodCardModel> recipeCardModels3;

  @override
  void initState(BuildContext context) {
    tabModel = whitelableapp_components_library_zjscap_util.createModel(
        context, () => whitelableapp_components_library_zjscap.TabModel());
    foodCardModels1 =
        whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels(
            () => whitelableapp_components_library_zjscap.FoodCardModel());
    recipeCardModels1 =
        whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels(
            () => whitelableapp_components_library_zjscap.FoodCardModel());
    recipeCardModels2 =
        whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels(
            () => whitelableapp_components_library_zjscap.FoodCardModel());
    foodCardModels2 =
        whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels(
            () => whitelableapp_components_library_zjscap.FoodCardModel());
    recipeCardModels3 =
        whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels(
            () => whitelableapp_components_library_zjscap.FoodCardModel());
  }

  @override
  void dispose() {
    tabModel.dispose();
    listViewPagingController1?.dispose();
    foodCardModels1.dispose();
    recipeCardModels1.dispose();
    recipeCardModels2.dispose();
    listViewPagingController4?.dispose();
    foodCardModels2.dispose();
    recipeCardModels3.dispose();
  }

  /// Additional helper methods.
  PagingController<ApiPagingParams, dynamic> setListViewController1(
    Function(ApiPagingParams) apiCall,
  ) {
    listViewApiCall1 = apiCall;
    return listViewPagingController1 ??= _createListViewController1(apiCall);
  }

  PagingController<ApiPagingParams, dynamic> _createListViewController1(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller..addPageRequestListener(listViewGetAllFoodPage1);
  }

  void listViewGetAllFoodPage1(ApiPagingParams nextPageMarker) =>
      listViewApiCall1!(nextPageMarker).then((listViewGetAllFoodResponse) {
        final pageItems = (FoodGuideGroup.getAllFoodCall.foodList(
                  listViewGetAllFoodResponse.jsonBody,
                )! ??
                [])
            .toList();
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        listViewPagingController1?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse: listViewGetAllFoodResponse,
                )
              : null,
        );
      });

  Future waitForOnePageForListView1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete =
          (listViewPagingController1?.nextPageKey?.nextPageNumber ?? 0) > 0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  PagingController<ApiPagingParams, dynamic> setListViewController4(
    Function(ApiPagingParams) apiCall,
  ) {
    listViewApiCall4 = apiCall;
    return listViewPagingController4 ??= _createListViewController4(apiCall);
  }

  PagingController<ApiPagingParams, dynamic> _createListViewController4(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller..addPageRequestListener(listViewGetAllFoodPage4);
  }

  void listViewGetAllFoodPage4(ApiPagingParams nextPageMarker) =>
      listViewApiCall4!(nextPageMarker).then((listViewGetAllFoodResponse) {
        final pageItems = (FoodGuideGroup.getAllFoodCall.foodList(
                  listViewGetAllFoodResponse.jsonBody,
                )! ??
                [])
            .toList();
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        listViewPagingController4?.appendPage(
          pageItems,
          (pageItems.length > 0)
              ? ApiPagingParams(
                  nextPageNumber: nextPageMarker.nextPageNumber + 1,
                  numItems: newNumItems,
                  lastResponse: listViewGetAllFoodResponse,
                )
              : null,
        );
      });

  Future waitForOnePageForListView4({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete =
          (listViewPagingController4?.nextPageKey?.nextPageNumber ?? 0) > 0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}

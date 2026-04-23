import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import 'food_list_component_widget.dart' show FoodListComponentWidget;
import 'package:ff_commons/api_requests/api_paging_params.dart';
import 'package:whitelableapp_components_library_zjscap/cards/cardcomponents/slidable_list_item/slidable_list_item_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/tabs/tab/tab_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class FoodListComponentModel extends FlutterFlowModel<FoodListComponentWidget> {
  ///  Local state fields for this component.

  List<String> tabsList = [];
  void addToTabsList(String item) => tabsList.add(item);
  void removeFromTabsList(String item) => tabsList.remove(item);
  void removeAtIndexFromTabsList(int index) => tabsList.removeAt(index);
  void insertAtIndexInTabsList(int index, String item) =>
      tabsList.insert(index, item);
  void updateTabsListAtIndex(int index, Function(String) updateFn) =>
      tabsList[index] = updateFn(tabsList[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (GET Food Categories)] action in FoodListComponent widget.
  ApiCallResponse? categoryResultResponse;
  // Model for tab component.
  late whitelableapp_components_library_zjscap.TabModel tabModel;
  // State field(s) for ListView widget.

  PagingController<ApiPagingParams, dynamic>? listViewPagingController;
  Function(ApiPagingParams nextPageMarker)? listViewApiCall;

  // Models for slidable_list_item dynamic component.
  late whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels<
          whitelableapp_components_library_zjscap.SlidableListItemModel>
      slidableListItemModels;
  // Stores action output result for [Backend Call - API (Remove Favourite recipe for user)] action in slidable_list_item widget.
  ApiCallResponse? apiResult7d5;
  // Stores action output result for [Backend Call - API (Save Fav food to user)] action in slidable_list_item widget.
  ApiCallResponse? apiResultsmk;

  @override
  void initState(BuildContext context) {
    tabModel = whitelableapp_components_library_zjscap_util.createModel(
        context, () => whitelableapp_components_library_zjscap.TabModel());
    slidableListItemModels = whitelableapp_components_library_zjscap_util
        .FlutterFlowDynamicModels(() =>
            whitelableapp_components_library_zjscap.SlidableListItemModel());
  }

  @override
  void dispose() {
    tabModel.dispose();
    listViewPagingController?.dispose();
    slidableListItemModels.dispose();
  }

  /// Additional helper methods.
  PagingController<ApiPagingParams, dynamic> setListViewController(
    Function(ApiPagingParams) apiCall,
  ) {
    listViewApiCall = apiCall;
    return listViewPagingController ??= _createListViewController(apiCall);
  }

  PagingController<ApiPagingParams, dynamic> _createListViewController(
    Function(ApiPagingParams) query,
  ) {
    final controller = PagingController<ApiPagingParams, dynamic>(
      firstPageKey: ApiPagingParams(
        nextPageNumber: 0,
        numItems: 0,
        lastResponse: null,
      ),
    );
    return controller..addPageRequestListener(listViewGetAllFoodPage);
  }

  void listViewGetAllFoodPage(ApiPagingParams nextPageMarker) =>
      listViewApiCall!(nextPageMarker).then((listViewGetAllFoodResponse) {
        final pageItems = (FoodGuideGroup.getAllFoodCall.foodList(
                  listViewGetAllFoodResponse.jsonBody,
                )! ??
                [])
            .toList();
        final newNumItems = nextPageMarker.numItems + pageItems.length;
        listViewPagingController?.appendPage(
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

  Future waitForOnePageForListView({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete =
          (listViewPagingController?.nextPageKey?.nextPageNumber ?? 0) > 0;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}

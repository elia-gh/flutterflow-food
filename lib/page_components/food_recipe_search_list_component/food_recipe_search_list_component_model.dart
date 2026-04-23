import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'food_recipe_search_list_component_widget.dart'
    show FoodRecipeSearchListComponentWidget;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/inputs/custom_text_field/custom_text_field_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';

class FoodRecipeSearchListComponentModel
    extends FlutterFlowModel<FoodRecipeSearchListComponentWidget> {
  ///  Local state fields for this component.

  bool? hasNoResultFound = false;

  List<dynamic> recipeSearchResult = [];
  void addToRecipeSearchResult(dynamic item) => recipeSearchResult.add(item);
  void removeFromRecipeSearchResult(dynamic item) =>
      recipeSearchResult.remove(item);
  void removeAtIndexFromRecipeSearchResult(int index) =>
      recipeSearchResult.removeAt(index);
  void insertAtIndexInRecipeSearchResult(int index, dynamic item) =>
      recipeSearchResult.insert(index, item);
  void updateRecipeSearchResultAtIndex(int index, Function(dynamic) updateFn) =>
      recipeSearchResult[index] = updateFn(recipeSearchResult[index]);

  String? searchFieldText;

  ///  State fields for stateful widgets in this component.

  // Model for CustomTextField component.
  late whitelableapp_components_library_zjscap.CustomTextFieldModel
      customTextFieldModel;
  // Stores action output result for [Backend Call - API (Get Recipe)] action in CustomTextField widget.
  ApiCallResponse? foodRecipeSeachResult;
  // Stores action output result for [Backend Call - API (Get Recipe)] action in recent_search_suggestion widget.
  ApiCallResponse? recipeSearchResultFromRecent;

  @override
  void initState(BuildContext context) {
    customTextFieldModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.CustomTextFieldModel());
  }

  @override
  void dispose() {
    customTextFieldModel.dispose();
  }
}

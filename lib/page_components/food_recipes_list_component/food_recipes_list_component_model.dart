import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'food_recipes_list_component_widget.dart'
    show FoodRecipesListComponentWidget;
import 'package:whitelableapp_components_library_zjscap/cards/food_column_card/food_column_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/tabs/tab/tab_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';

class FoodRecipesListComponentModel
    extends FlutterFlowModel<FoodRecipesListComponentWidget> {
  ///  Local state fields for this component.

  String? localSelectedTab;

  List<dynamic> suggestedRecipesList = [];
  void addToSuggestedRecipesList(dynamic item) =>
      suggestedRecipesList.add(item);
  void removeFromSuggestedRecipesList(dynamic item) =>
      suggestedRecipesList.remove(item);
  void removeAtIndexFromSuggestedRecipesList(int index) =>
      suggestedRecipesList.removeAt(index);
  void insertAtIndexInSuggestedRecipesList(int index, dynamic item) =>
      suggestedRecipesList.insert(index, item);
  void updateSuggestedRecipesListAtIndex(
          int index, Function(dynamic) updateFn) =>
      suggestedRecipesList[index] = updateFn(suggestedRecipesList[index]);

  List<dynamic> allRecipesList = [];
  void addToAllRecipesList(dynamic item) => allRecipesList.add(item);
  void removeFromAllRecipesList(dynamic item) => allRecipesList.remove(item);
  void removeAtIndexFromAllRecipesList(int index) =>
      allRecipesList.removeAt(index);
  void insertAtIndexInAllRecipesList(int index, dynamic item) =>
      allRecipesList.insert(index, item);
  void updateAllRecipesListAtIndex(int index, Function(dynamic) updateFn) =>
      allRecipesList[index] = updateFn(allRecipesList[index]);

  List<dynamic> savedRecipesList = [];
  void addToSavedRecipesList(dynamic item) => savedRecipesList.add(item);
  void removeFromSavedRecipesList(dynamic item) =>
      savedRecipesList.remove(item);
  void removeAtIndexFromSavedRecipesList(int index) =>
      savedRecipesList.removeAt(index);
  void insertAtIndexInSavedRecipesList(int index, dynamic item) =>
      savedRecipesList.insert(index, item);
  void updateSavedRecipesListAtIndex(int index, Function(dynamic) updateFn) =>
      savedRecipesList[index] = updateFn(savedRecipesList[index]);

  List<dynamic> favouriteRecipesList = [];
  void addToFavouriteRecipesList(dynamic item) =>
      favouriteRecipesList.add(item);
  void removeFromFavouriteRecipesList(dynamic item) =>
      favouriteRecipesList.remove(item);
  void removeAtIndexFromFavouriteRecipesList(int index) =>
      favouriteRecipesList.removeAt(index);
  void insertAtIndexInFavouriteRecipesList(int index, dynamic item) =>
      favouriteRecipesList.insert(index, item);
  void updateFavouriteRecipesListAtIndex(
          int index, Function(dynamic) updateFn) =>
      favouriteRecipesList[index] = updateFn(favouriteRecipesList[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Random List of Recipe ideas)] action in FoodRecipesListComponent widget.
  ApiCallResponse? suggestedRecipeList;
  // Stores action output result for [Backend Call - API (Get Recipe)] action in FoodRecipesListComponent widget.
  ApiCallResponse? allRecipeList;
  // Stores action output result for [Backend Call - API (Get Saved Recipe)] action in FoodRecipesListComponent widget.
  ApiCallResponse? favouritesRecipeList;
  // Stores action output result for [Backend Call - API (Get Saved Recipe)] action in FoodRecipesListComponent widget.
  ApiCallResponse? savedRecipeList;
  // Model for tab component.
  late whitelableapp_components_library_zjscap.TabModel tabModel;
  // Models for food_column_card_recipe.
  late whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels<
          whitelableapp_components_library_zjscap.FoodColumnCardModel>
      foodColumnCardRecipeModels;
  // Stores action output result for [Backend Call - API (Remove  Favourite Recipe For a User)] action in food_column_card_recipe widget.
  ApiCallResponse? removefavoriterecipe;
  // Stores action output result for [Backend Call - API (Set Favorite Recipe For User)] action in food_column_card_recipe widget.
  ApiCallResponse? addfavoriterecipe;
  // Models for food_column_card_suggestion.
  late whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels<
          whitelableapp_components_library_zjscap.FoodColumnCardModel>
      foodColumnCardSuggestionModels1;
  // Models for food_column_card_suggestion.
  late whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels<
          whitelableapp_components_library_zjscap.FoodColumnCardModel>
      foodColumnCardSuggestionModels2;
  // Models for food_column_card_suggestion.
  late whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels<
          whitelableapp_components_library_zjscap.FoodColumnCardModel>
      foodColumnCardSuggestionModels3;

  @override
  void initState(BuildContext context) {
    tabModel = whitelableapp_components_library_zjscap_util.createModel(
        context, () => whitelableapp_components_library_zjscap.TabModel());
    foodColumnCardRecipeModels =
        whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels(
            () =>
                whitelableapp_components_library_zjscap.FoodColumnCardModel());
    foodColumnCardSuggestionModels1 =
        whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels(
            () =>
                whitelableapp_components_library_zjscap.FoodColumnCardModel());
    foodColumnCardSuggestionModels2 =
        whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels(
            () =>
                whitelableapp_components_library_zjscap.FoodColumnCardModel());
    foodColumnCardSuggestionModels3 =
        whitelableapp_components_library_zjscap_util.FlutterFlowDynamicModels(
            () =>
                whitelableapp_components_library_zjscap.FoodColumnCardModel());
  }

  @override
  void dispose() {
    tabModel.dispose();
    foodColumnCardRecipeModels.dispose();
    foodColumnCardSuggestionModels1.dispose();
    foodColumnCardSuggestionModels2.dispose();
    foodColumnCardSuggestionModels3.dispose();
  }
}

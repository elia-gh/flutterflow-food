import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'food_single_item_detail_component_widget.dart'
    show FoodSingleItemDetailComponentWidget;
import 'package:whitelableapp_components_library_zjscap/cards/food_single_item/food_single_item_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/useful_tips_default/useful_tips_default_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/graphs/rating_list_item/rating_list_item_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/list_items/nutrition_breakdown_list/nutrition_breakdown_list_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_food_macros/subcard_food_macros_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';

class FoodSingleItemDetailComponentModel
    extends FlutterFlowModel<FoodSingleItemDetailComponentWidget> {
  ///  Local state fields for this component.

  int? foodId;

  String? calories;

  dynamic carbsContent;

  dynamic fatContent;

  dynamic proteinContent;

  dynamic vitaminsContent;

  dynamic mineralContent;

  bool? isFavorite = false;

  String? selectedTab = 'about';

  bool? isLocalFavorite = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (getSingleFood)] action in FoodSingleItemDetailComponent widget.
  ApiCallResponse? singleFoodItem;
  // Model for food_single_item component.
  late whitelableapp_components_library_zjscap.FoodSingleItemModel
      foodSingleItemModel;
  // Stores action output result for [Backend Call - API (POST Food Component Mark As Allergy)] action in food_single_item widget.
  ApiCallResponse? markAsAllergySuccessful;
  // Stores action output result for [Backend Call - API (POST Add Food to Shopping Basket)] action in food_single_item widget.
  ApiCallResponse? addToBasketAPIResult;
  // Stores action output result for [Backend Call - API (Remove Favourite recipe for user)] action in food_single_item widget.
  ApiCallResponse? apiResultbxw;
  // Stores action output result for [Backend Call - API (Save Fav food to user)] action in food_single_item widget.
  ApiCallResponse? apiResultych;
  // Model for subcard_food_macros component.
  late whitelableapp_components_library_zjscap.SubcardFoodMacrosModel
      subcardFoodMacrosModel;
  // Model for rating_list_item component.
  late whitelableapp_components_library_zjscap.RatingListItemModel
      ratingListItemModel1;
  // Model for rating_list_item component.
  late whitelableapp_components_library_zjscap.RatingListItemModel
      ratingListItemModel2;
  // Model for rating_list_item component.
  late whitelableapp_components_library_zjscap.RatingListItemModel
      ratingListItemModel3;
  // Model for rating_list_item component.
  late whitelableapp_components_library_zjscap.RatingListItemModel
      ratingListItemModel4;
  // Model for rating_list_item component.
  late whitelableapp_components_library_zjscap.RatingListItemModel
      ratingListItemModel5;
  // Model for warning_tips_default.
  late whitelableapp_components_library_zjscap.UsefulTipsDefaultModel
      warningTipsDefaultModel;
  // Model for nutrition_breakdown_list component.
  late whitelableapp_components_library_zjscap.NutritionBreakdownListModel
      nutritionBreakdownListModel1;
  // Model for nutrition_breakdown_list component.
  late whitelableapp_components_library_zjscap.NutritionBreakdownListModel
      nutritionBreakdownListModel2;
  // Model for nutrition_breakdown_list component.
  late whitelableapp_components_library_zjscap.NutritionBreakdownListModel
      nutritionBreakdownListModel3;
  // Model for nutrition_breakdown_list component.
  late whitelableapp_components_library_zjscap.NutritionBreakdownListModel
      nutritionBreakdownListModel4;
  // Model for nutrition_breakdown_list component.
  late whitelableapp_components_library_zjscap.NutritionBreakdownListModel
      nutritionBreakdownListModel5;

  @override
  void initState(BuildContext context) {
    foodSingleItemModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.FoodSingleItemModel());
    subcardFoodMacrosModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SubcardFoodMacrosModel());
    ratingListItemModel1 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.RatingListItemModel());
    ratingListItemModel2 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.RatingListItemModel());
    ratingListItemModel3 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.RatingListItemModel());
    ratingListItemModel4 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.RatingListItemModel());
    ratingListItemModel5 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.RatingListItemModel());
    warningTipsDefaultModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .UsefulTipsDefaultModel());
    nutritionBreakdownListModel1 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .NutritionBreakdownListModel());
    nutritionBreakdownListModel2 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .NutritionBreakdownListModel());
    nutritionBreakdownListModel3 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .NutritionBreakdownListModel());
    nutritionBreakdownListModel4 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .NutritionBreakdownListModel());
    nutritionBreakdownListModel5 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .NutritionBreakdownListModel());
  }

  @override
  void dispose() {
    foodSingleItemModel.dispose();
    subcardFoodMacrosModel.dispose();
    ratingListItemModel1.dispose();
    ratingListItemModel2.dispose();
    ratingListItemModel3.dispose();
    ratingListItemModel4.dispose();
    ratingListItemModel5.dispose();
    warningTipsDefaultModel.dispose();
    nutritionBreakdownListModel1.dispose();
    nutritionBreakdownListModel2.dispose();
    nutritionBreakdownListModel3.dispose();
    nutritionBreakdownListModel4.dispose();
    nutritionBreakdownListModel5.dispose();
  }
}

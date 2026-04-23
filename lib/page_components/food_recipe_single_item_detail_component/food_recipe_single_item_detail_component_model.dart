import '/backend/api_requests/api_calls.dart';
import '/components/a_i_header/a_i_header_widget.dart';
import '/components/macro_stats_card/macro_stats_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'food_recipe_single_item_detail_component_widget.dart'
    show FoodRecipeSingleItemDetailComponentWidget;
import 'package:whitelableapp_components_library_zjscap/cards/food_text_card/food_text_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/large_food_single_card/large_food_single_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_food_macros_no_bg/subcard_food_macros_no_bg_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';

class FoodRecipeSingleItemDetailComponentModel
    extends FlutterFlowModel<FoodRecipeSingleItemDetailComponentWidget> {
  ///  Local state fields for this component.

  String selectedTab = 'ingredients';

  bool isLocalFavorite = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Get Single Recipe)] action in FoodRecipeSingleItemDetailComponent widget.
  ApiCallResponse? getsinglereciperesult;
  // Model for AIHeader component.
  late AIHeaderModel aIHeaderModel;
  // Model for large_food_single_card component.
  late whitelableapp_components_library_zjscap.LargeFoodSingleCardModel
      largeFoodSingleCardModel;
  // Stores action output result for [Backend Call - API (Remove  Favourite Recipe For a User)] action in large_food_single_card widget.
  ApiCallResponse? removesavefavoriterecipe;
  // Stores action output result for [Backend Call - API (Set Favorite Recipe For User)] action in large_food_single_card widget.
  ApiCallResponse? savefavoriterecipe;
  // Model for subcard_food_macros_no_bg component.
  late whitelableapp_components_library_zjscap.SubcardFoodMacrosNoBgModel
      subcardFoodMacrosNoBgModel;
  // Model for food_text_card component.
  late whitelableapp_components_library_zjscap.FoodTextCardModel
      foodTextCardModel;
  // Model for MacroStatsCard component.
  late MacroStatsCardModel macroStatsCardModel;

  @override
  void initState(BuildContext context) {
    aIHeaderModel = createModel(context, () => AIHeaderModel());
    largeFoodSingleCardModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .LargeFoodSingleCardModel());
    subcardFoodMacrosNoBgModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SubcardFoodMacrosNoBgModel());
    foodTextCardModel =
        whitelableapp_components_library_zjscap_util.createModel(context,
            () => whitelableapp_components_library_zjscap.FoodTextCardModel());
    macroStatsCardModel = createModel(context, () => MacroStatsCardModel());
  }

  @override
  void dispose() {
    aIHeaderModel.dispose();
    largeFoodSingleCardModel.dispose();
    subcardFoodMacrosNoBgModel.dispose();
    foodTextCardModel.dispose();
    macroStatsCardModel.dispose();
  }
}

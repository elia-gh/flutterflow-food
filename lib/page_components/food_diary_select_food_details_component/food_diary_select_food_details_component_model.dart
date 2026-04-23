import '/components/macro_stats_card/macro_stats_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'food_diary_select_food_details_component_widget.dart'
    show FoodDiarySelectFoodDetailsComponentWidget;
import 'package:whitelableapp_components_library_zjscap/cards/food_overview_single_card/food_overview_single_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/list_items/nutrition_breakdown_list/nutrition_breakdown_list_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_food_macros_no_bg/subcard_food_macros_no_bg_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';

class FoodDiarySelectFoodDetailsComponentModel
    extends FlutterFlowModel<FoodDiarySelectFoodDetailsComponentWidget> {
  ///  Local state fields for this component.

  String? selectedTab = 'about';

  ///  State fields for stateful widgets in this component.

  // Model for food_overview_single_card component.
  late whitelableapp_components_library_zjscap.FoodOverviewSingleCardModel
      foodOverviewSingleCardModel;
  // Model for subcard_food_macros_no_bg component.
  late whitelableapp_components_library_zjscap.SubcardFoodMacrosNoBgModel
      subcardFoodMacrosNoBgModel;
  // Model for MacroStatsCard component.
  late MacroStatsCardModel macroStatsCardModel;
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

  @override
  void initState(BuildContext context) {
    foodOverviewSingleCardModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .FoodOverviewSingleCardModel());
    subcardFoodMacrosNoBgModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SubcardFoodMacrosNoBgModel());
    macroStatsCardModel = createModel(context, () => MacroStatsCardModel());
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
  }

  @override
  void dispose() {
    foodOverviewSingleCardModel.dispose();
    subcardFoodMacrosNoBgModel.dispose();
    macroStatsCardModel.dispose();
    nutritionBreakdownListModel1.dispose();
    nutritionBreakdownListModel2.dispose();
    nutritionBreakdownListModel3.dispose();
    nutritionBreakdownListModel4.dispose();
  }
}

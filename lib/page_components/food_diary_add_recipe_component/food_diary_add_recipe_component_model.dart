import '/components/a_i_header/a_i_header_widget.dart';
import '/components/macro_stats_card/macro_stats_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'food_diary_add_recipe_component_widget.dart'
    show FoodDiaryAddRecipeComponentWidget;
import 'package:whitelableapp_components_library_zjscap/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/large_food_single_card/large_food_single_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_food_macros_no_bg/subcard_food_macros_no_bg_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';

class FoodDiaryAddRecipeComponentModel
    extends FlutterFlowModel<FoodDiaryAddRecipeComponentWidget> {
  ///  Local state fields for this component.

  int? foodId;

  String? calories;

  String? image;

  String? foodTitle;

  String? ingredients = 'Ingredients';

  String? minutes = 'Minutes';

  String? servings = 'Servings';

  String? selectedTab = 'about';

  ///  State fields for stateful widgets in this component.

  // Model for Secondary_button_round component.
  late whitelableapp_components_library_zjscap.SecondaryButtonRoundModel
      secondaryButtonRoundModel1;
  // Model for AIHeader component.
  late AIHeaderModel aIHeaderModel;
  // Model for Secondary_button_round component.
  late whitelableapp_components_library_zjscap.SecondaryButtonRoundModel
      secondaryButtonRoundModel2;
  // Model for large_food_single_card component.
  late whitelableapp_components_library_zjscap.LargeFoodSingleCardModel
      largeFoodSingleCardModel;
  // Model for subcard_food_macros_no_bg component.
  late whitelableapp_components_library_zjscap.SubcardFoodMacrosNoBgModel
      subcardFoodMacrosNoBgModel;
  // Model for MacroStatsCard component.
  late MacroStatsCardModel macroStatsCardModel;

  @override
  void initState(BuildContext context) {
    secondaryButtonRoundModel1 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SecondaryButtonRoundModel());
    aIHeaderModel = createModel(context, () => AIHeaderModel());
    secondaryButtonRoundModel2 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SecondaryButtonRoundModel());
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
    macroStatsCardModel = createModel(context, () => MacroStatsCardModel());
  }

  @override
  void dispose() {
    secondaryButtonRoundModel1.dispose();
    aIHeaderModel.dispose();
    secondaryButtonRoundModel2.dispose();
    largeFoodSingleCardModel.dispose();
    subcardFoodMacrosNoBgModel.dispose();
    macroStatsCardModel.dispose();
  }
}

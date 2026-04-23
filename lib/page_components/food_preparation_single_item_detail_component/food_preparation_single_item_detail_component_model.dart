import '/flutter_flow/flutter_flow_util.dart';
import 'food_preparation_single_item_detail_component_widget.dart'
    show FoodPreparationSingleItemDetailComponentWidget;
import 'package:whitelableapp_components_library_zjscap/buttons/button/secondary_button/secondary_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/prep_food_card/prep_food_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/useful_tips_default/useful_tips_default_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:flutter/material.dart';

class FoodPreparationSingleItemDetailComponentModel
    extends FlutterFlowModel<FoodPreparationSingleItemDetailComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for prep_food_card component.
  late whitelableapp_components_library_zjscap.PrepFoodCardModel
      prepFoodCardModel;
  // Model for useful_tips_default component.
  late whitelableapp_components_library_zjscap.UsefulTipsDefaultModel
      usefulTipsDefaultModel;
  // Model for warning_tips_default.
  late whitelableapp_components_library_zjscap.UsefulTipsDefaultModel
      warningTipsDefaultModel;
  // Model for Secondary_button component.
  late whitelableapp_components_library_zjscap.SecondaryButtonModel
      secondaryButtonModel;

  @override
  void initState(BuildContext context) {
    prepFoodCardModel =
        whitelableapp_components_library_zjscap_util.createModel(context,
            () => whitelableapp_components_library_zjscap.PrepFoodCardModel());
    usefulTipsDefaultModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .UsefulTipsDefaultModel());
    warningTipsDefaultModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .UsefulTipsDefaultModel());
    secondaryButtonModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.SecondaryButtonModel());
  }

  @override
  void dispose() {
    prepFoodCardModel.dispose();
    usefulTipsDefaultModel.dispose();
    warningTipsDefaultModel.dispose();
    secondaryButtonModel.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import 'food_guide_single_item_details_component_widget.dart'
    show FoodGuideSingleItemDetailsComponentWidget;
import 'package:whitelableapp_components_library_zjscap/cards/food_overview_single_card/food_overview_single_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:flutter/material.dart';

class FoodGuideSingleItemDetailsComponentModel
    extends FlutterFlowModel<FoodGuideSingleItemDetailsComponentWidget> {
  ///  Local state fields for this component.

  String? title;

  String? image;

  String? description;

  List<String> tips = [];
  void addToTips(String item) => tips.add(item);
  void removeFromTips(String item) => tips.remove(item);
  void removeAtIndexFromTips(int index) => tips.removeAt(index);
  void insertAtIndexInTips(int index, String item) => tips.insert(index, item);
  void updateTipsAtIndex(int index, Function(String) updateFn) =>
      tips[index] = updateFn(tips[index]);

  bool isFoodFavorited = false;

  ///  State fields for stateful widgets in this component.

  // Model for food_overview_single_card component.
  late whitelableapp_components_library_zjscap.FoodOverviewSingleCardModel
      foodOverviewSingleCardModel;

  @override
  void initState(BuildContext context) {
    foodOverviewSingleCardModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .FoodOverviewSingleCardModel());
  }

  @override
  void dispose() {
    foodOverviewSingleCardModel.dispose();
  }
}

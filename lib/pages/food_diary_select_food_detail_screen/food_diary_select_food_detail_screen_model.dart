import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_diary_select_food_details_component/food_diary_select_food_details_component_widget.dart';
import '/index.dart';
import 'food_diary_select_food_detail_screen_widget.dart'
    show FoodDiarySelectFoodDetailScreenWidget;
import 'package:flutter/material.dart';

class FoodDiarySelectFoodDetailScreenModel
    extends FlutterFlowModel<FoodDiarySelectFoodDetailScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodDiarySelectFoodDetailsComponent component.
  late FoodDiarySelectFoodDetailsComponentModel
      foodDiarySelectFoodDetailsComponentModel;

  @override
  void initState(BuildContext context) {
    foodDiarySelectFoodDetailsComponentModel =
        createModel(context, () => FoodDiarySelectFoodDetailsComponentModel());
  }

  @override
  void dispose() {
    foodDiarySelectFoodDetailsComponentModel.dispose();
  }
}

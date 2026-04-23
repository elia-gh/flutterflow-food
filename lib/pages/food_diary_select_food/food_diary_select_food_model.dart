import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_diary_select_food_component/food_diary_select_food_component_widget.dart';
import '/index.dart';
import 'food_diary_select_food_widget.dart' show FoodDiarySelectFoodWidget;
import 'package:flutter/material.dart';

class FoodDiarySelectFoodModel
    extends FlutterFlowModel<FoodDiarySelectFoodWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodDiarySelectFoodComponent component.
  late FoodDiarySelectFoodComponentModel foodDiarySelectFoodComponentModel;

  @override
  void initState(BuildContext context) {
    foodDiarySelectFoodComponentModel =
        createModel(context, () => FoodDiarySelectFoodComponentModel());
  }

  @override
  void dispose() {
    foodDiarySelectFoodComponentModel.dispose();
  }
}

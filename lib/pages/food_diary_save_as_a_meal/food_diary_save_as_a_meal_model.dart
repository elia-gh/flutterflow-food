import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_diary_save_as_meal_component/food_diary_save_as_meal_component_widget.dart';
import '/index.dart';
import 'food_diary_save_as_a_meal_widget.dart' show FoodDiarySaveAsAMealWidget;
import 'package:flutter/material.dart';

class FoodDiarySaveAsAMealModel
    extends FlutterFlowModel<FoodDiarySaveAsAMealWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodDiarySaveAsMealComponent component.
  late FoodDiarySaveAsMealComponentModel foodDiarySaveAsMealComponentModel;

  @override
  void initState(BuildContext context) {
    foodDiarySaveAsMealComponentModel =
        createModel(context, () => FoodDiarySaveAsMealComponentModel());
  }

  @override
  void dispose() {
    foodDiarySaveAsMealComponentModel.dispose();
  }
}

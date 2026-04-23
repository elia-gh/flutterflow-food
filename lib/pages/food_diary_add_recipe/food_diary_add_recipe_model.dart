import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_diary_add_recipe_component/food_diary_add_recipe_component_widget.dart';
import '/index.dart';
import 'food_diary_add_recipe_widget.dart' show FoodDiaryAddRecipeWidget;
import 'package:flutter/material.dart';

class FoodDiaryAddRecipeModel
    extends FlutterFlowModel<FoodDiaryAddRecipeWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodDiaryAddRecipeComponent component.
  late FoodDiaryAddRecipeComponentModel foodDiaryAddRecipeComponentModel;

  @override
  void initState(BuildContext context) {
    foodDiaryAddRecipeComponentModel =
        createModel(context, () => FoodDiaryAddRecipeComponentModel());
  }

  @override
  void dispose() {
    foodDiaryAddRecipeComponentModel.dispose();
  }
}

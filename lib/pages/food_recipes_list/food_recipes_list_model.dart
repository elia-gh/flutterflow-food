import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_recipes_list_component/food_recipes_list_component_widget.dart';
import '/index.dart';
import 'food_recipes_list_widget.dart' show FoodRecipesListWidget;
import 'package:flutter/material.dart';

class FoodRecipesListModel extends FlutterFlowModel<FoodRecipesListWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodRecipesListComponent component.
  late FoodRecipesListComponentModel foodRecipesListComponentModel;

  @override
  void initState(BuildContext context) {
    foodRecipesListComponentModel =
        createModel(context, () => FoodRecipesListComponentModel());
  }

  @override
  void dispose() {
    foodRecipesListComponentModel.dispose();
  }
}

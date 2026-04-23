import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_recipe_search_list_component/food_recipe_search_list_component_widget.dart';
import '/index.dart';
import 'food_recipe_search_list_widget.dart' show FoodRecipeSearchListWidget;
import 'package:flutter/material.dart';

class FoodRecipeSearchListModel
    extends FlutterFlowModel<FoodRecipeSearchListWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodRecipeSearchListComponent component.
  late FoodRecipeSearchListComponentModel foodRecipeSearchListComponentModel;

  @override
  void initState(BuildContext context) {
    foodRecipeSearchListComponentModel =
        createModel(context, () => FoodRecipeSearchListComponentModel());
  }

  @override
  void dispose() {
    foodRecipeSearchListComponentModel.dispose();
  }

  /// Action blocks.
  Future recipeSearchFunction(BuildContext context) async {}
}

import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_recipe_single_item_detail_component/food_recipe_single_item_detail_component_widget.dart';
import '/index.dart';
import 'food_recipe_single_item_detail_widget.dart'
    show FoodRecipeSingleItemDetailWidget;
import 'package:flutter/material.dart';

class FoodRecipeSingleItemDetailModel
    extends FlutterFlowModel<FoodRecipeSingleItemDetailWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodRecipeSingleItemDetailComponent component.
  late FoodRecipeSingleItemDetailComponentModel
      foodRecipeSingleItemDetailComponentModel;

  @override
  void initState(BuildContext context) {
    foodRecipeSingleItemDetailComponentModel =
        createModel(context, () => FoodRecipeSingleItemDetailComponentModel());
  }

  @override
  void dispose() {
    foodRecipeSingleItemDetailComponentModel.dispose();
  }
}

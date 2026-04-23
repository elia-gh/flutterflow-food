import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_shopping_basket_component/food_shopping_basket_component_widget.dart';
import 'food_shopping_basket_widget.dart' show FoodShoppingBasketWidget;
import 'package:flutter/material.dart';

class FoodShoppingBasketModel
    extends FlutterFlowModel<FoodShoppingBasketWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodShoppingBasketComponent component.
  late FoodShoppingBasketComponentModel foodShoppingBasketComponentModel;

  @override
  void initState(BuildContext context) {
    foodShoppingBasketComponentModel =
        createModel(context, () => FoodShoppingBasketComponentModel());
  }

  @override
  void dispose() {
    foodShoppingBasketComponentModel.dispose();
  }
}

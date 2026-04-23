import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_preparation_component/food_preparation_component_widget.dart';
import 'food_preparation_widget.dart' show FoodPreparationWidget;
import 'package:flutter/material.dart';

class FoodPreparationModel extends FlutterFlowModel<FoodPreparationWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodPreparationComponent component.
  late FoodPreparationComponentModel foodPreparationComponentModel;

  @override
  void initState(BuildContext context) {
    foodPreparationComponentModel =
        createModel(context, () => FoodPreparationComponentModel());
  }

  @override
  void dispose() {
    foodPreparationComponentModel.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_list_component/food_list_component_widget.dart';
import '/index.dart';
import 'food_list_widget.dart' show FoodListWidget;
import 'package:flutter/material.dart';

class FoodListModel extends FlutterFlowModel<FoodListWidget> {
  ///  Local state fields for this page.

  int? trueStatus = 1;

  int? falseStatus = 0;

  ///  State fields for stateful widgets in this page.

  // Model for FoodListComponent component.
  late FoodListComponentModel foodListComponentModel;

  @override
  void initState(BuildContext context) {
    foodListComponentModel =
        createModel(context, () => FoodListComponentModel());
  }

  @override
  void dispose() {
    foodListComponentModel.dispose();
  }
}

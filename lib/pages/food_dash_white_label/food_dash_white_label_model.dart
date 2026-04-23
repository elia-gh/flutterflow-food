import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_dashboard_component/food_dashboard_component_widget.dart';
import 'food_dash_white_label_widget.dart' show FoodDashWhiteLabelWidget;
import 'package:flutter/material.dart';

class FoodDashWhiteLabelModel
    extends FlutterFlowModel<FoodDashWhiteLabelWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodDashboardComponent component.
  late FoodDashboardComponentModel foodDashboardComponentModel;

  @override
  void initState(BuildContext context) {
    foodDashboardComponentModel =
        createModel(context, () => FoodDashboardComponentModel());
  }

  @override
  void dispose() {
    foodDashboardComponentModel.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_metrics_component/food_metrics_component_widget.dart';
import '/index.dart';
import 'food_metrics_widget.dart' show FoodMetricsWidget;
import 'package:flutter/material.dart';

class FoodMetricsModel extends FlutterFlowModel<FoodMetricsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodMetricsComponent component.
  late FoodMetricsComponentModel foodMetricsComponentModel;

  @override
  void initState(BuildContext context) {
    foodMetricsComponentModel =
        createModel(context, () => FoodMetricsComponentModel());
  }

  @override
  void dispose() {
    foodMetricsComponentModel.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_chrono_component/food_chrono_component_widget.dart';
import 'food_chrono_widget.dart' show FoodChronoWidget;
import 'package:flutter/material.dart';

class FoodChronoModel extends FlutterFlowModel<FoodChronoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodChronoComponent component.
  late FoodChronoComponentModel foodChronoComponentModel;

  @override
  void initState(BuildContext context) {
    foodChronoComponentModel =
        createModel(context, () => FoodChronoComponentModel());
  }

  @override
  void dispose() {
    foodChronoComponentModel.dispose();
  }
}

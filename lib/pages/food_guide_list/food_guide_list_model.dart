import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_guide_list_component/food_guide_list_component_widget.dart';
import 'food_guide_list_widget.dart' show FoodGuideListWidget;
import 'package:flutter/material.dart';

class FoodGuideListModel extends FlutterFlowModel<FoodGuideListWidget> {
  ///  Local state fields for this page.

  bool isFoodFavorited = false;

  ///  State fields for stateful widgets in this page.

  // Model for FoodGuideListComponent component.
  late FoodGuideListComponentModel foodGuideListComponentModel;

  @override
  void initState(BuildContext context) {
    foodGuideListComponentModel =
        createModel(context, () => FoodGuideListComponentModel());
  }

  @override
  void dispose() {
    foodGuideListComponentModel.dispose();
  }
}

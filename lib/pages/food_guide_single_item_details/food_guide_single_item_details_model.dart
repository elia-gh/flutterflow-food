import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_guide_single_item_details_component/food_guide_single_item_details_component_widget.dart';
import 'food_guide_single_item_details_widget.dart'
    show FoodGuideSingleItemDetailsWidget;
import 'package:flutter/material.dart';

class FoodGuideSingleItemDetailsModel
    extends FlutterFlowModel<FoodGuideSingleItemDetailsWidget> {
  ///  Local state fields for this page.

  String selectedTab = 'about';

  bool isFoodFavorited = false;

  ///  State fields for stateful widgets in this page.

  // Model for FoodGuideSingleItemDetailsComponent component.
  late FoodGuideSingleItemDetailsComponentModel
      foodGuideSingleItemDetailsComponentModel;

  @override
  void initState(BuildContext context) {
    foodGuideSingleItemDetailsComponentModel =
        createModel(context, () => FoodGuideSingleItemDetailsComponentModel());
  }

  @override
  void dispose() {
    foodGuideSingleItemDetailsComponentModel.dispose();
  }
}

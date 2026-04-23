import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_single_item_detail_component/food_single_item_detail_component_widget.dart';
import '/index.dart';
import 'food_single_item_detail_widget.dart' show FoodSingleItemDetailWidget;
import 'package:flutter/material.dart';

class FoodSingleItemDetailModel
    extends FlutterFlowModel<FoodSingleItemDetailWidget> {
  ///  Local state fields for this page.

  String selectedTab = 'about';

  bool isLocalFavorite = false;

  ///  State fields for stateful widgets in this page.

  // Model for FoodSingleItemDetailComponent component.
  late FoodSingleItemDetailComponentModel foodSingleItemDetailComponentModel;

  @override
  void initState(BuildContext context) {
    foodSingleItemDetailComponentModel =
        createModel(context, () => FoodSingleItemDetailComponentModel());
  }

  @override
  void dispose() {
    foodSingleItemDetailComponentModel.dispose();
  }
}

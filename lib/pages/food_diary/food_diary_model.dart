import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_diary_component/food_diary_component_widget.dart';
import '/index.dart';
import 'food_diary_widget.dart' show FoodDiaryWidget;
import 'package:flutter/material.dart';

class FoodDiaryModel extends FlutterFlowModel<FoodDiaryWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for FoodDiaryComponent component.
  late FoodDiaryComponentModel foodDiaryComponentModel;

  @override
  void initState(BuildContext context) {
    foodDiaryComponentModel =
        createModel(context, () => FoodDiaryComponentModel());
  }

  @override
  void dispose() {
    foodDiaryComponentModel.dispose();
  }
}

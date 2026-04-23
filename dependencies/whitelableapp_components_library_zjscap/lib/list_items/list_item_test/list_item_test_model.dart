import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/nutrition_breakdown_list/nutrition_breakdown_list_widget.dart';
import '/list_items/plan_list/plan_list_widget.dart';
import '/list_items/reps/reps_widget.dart';
import '/list_items/sets/sets_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'list_item_test_widget.dart' show ListItemTestWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ListItemTestModel extends FlutterFlowModel<ListItemTestWidget> {
  ///  Local state fields for this page.

  String? selectedPlan;

  ///  State fields for stateful widgets in this page.

  // Model for nutrition_breakdown_list component.
  late NutritionBreakdownListModel nutritionBreakdownListModel;
  // Model for reps component.
  late RepsModel repsModel;
  // Model for sets component.
  late SetsModel setsModel;

  @override
  void initState(BuildContext context) {
    nutritionBreakdownListModel =
        createModel(context, () => NutritionBreakdownListModel());
    repsModel = createModel(context, () => RepsModel());
    setsModel = createModel(context, () => SetsModel());
  }

  @override
  void dispose() {
    nutritionBreakdownListModel.dispose();
    repsModel.dispose();
    setsModel.dispose();
  }
}

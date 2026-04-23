import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/slider_progress_bar_with_label/slider_progress_bar_with_label_widget.dart';
import '/subcard/subcard_med_plan_list/subcard_med_plan_list_widget.dart';
import '/subcard/subcard_small_reps/subcard_small_reps_widget.dart';
import '/subcard/subcard_xl_sets/subcard_xl_sets_widget.dart';
import '/subcard/subcard_xl_water_settings/subcard_xl_water_settings_widget.dart';
import '/subcard/subcard_xs/subcard_xs_widget.dart';
import '/subcard/subcard_xs_action_selection_no_bg/subcard_xs_action_selection_no_bg_widget.dart';
import 'dart:ui';
import 'subcardtest_page2_widget.dart' show SubcardtestPage2Widget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class SubcardtestPage2Model extends FlutterFlowModel<SubcardtestPage2Widget> {
  ///  Local state fields for this page.

  List<String> items = ['Item 1'];
  void addToItems(String item) => items.add(item);
  void removeFromItems(String item) => items.remove(item);
  void removeAtIndexFromItems(int index) => items.removeAt(index);
  void insertAtIndexInItems(int index, String item) =>
      items.insert(index, item);
  void updateItemsAtIndex(int index, Function(String) updateFn) =>
      items[index] = updateFn(items[index]);

  ///  State fields for stateful widgets in this page.

  // Models for subcard_med_plan_list dynamic component.
  late FlutterFlowDynamicModels<SubcardMedPlanListModel>
      subcardMedPlanListModels;
  // Model for subcard_xl_water_settings component.
  late SubcardXlWaterSettingsModel subcardXlWaterSettingsModel;
  // Model for subcard_xs component.
  late SubcardXsModel subcardXsModel1;
  // Model for subcard_xs component.
  late SubcardXsModel subcardXsModel2;
  // Model for subcard_xs component.
  late SubcardXsModel subcardXsModel3;
  // Model for subcard_small_reps component.
  late SubcardSmallRepsModel subcardSmallRepsModel;
  // Model for subcard_xs_action_selection_no_bg component.
  late SubcardXsActionSelectionNoBgModel subcardXsActionSelectionNoBgModel;
  // Model for subcard_xl_sets component.
  late SubcardXlSetsModel subcardXlSetsModel;
  // Model for slider_progress_bar_with_label component.
  late SliderProgressBarWithLabelModel sliderProgressBarWithLabelModel;

  @override
  void initState(BuildContext context) {
    subcardMedPlanListModels =
        FlutterFlowDynamicModels(() => SubcardMedPlanListModel());
    subcardXlWaterSettingsModel =
        createModel(context, () => SubcardXlWaterSettingsModel());
    subcardXsModel1 = createModel(context, () => SubcardXsModel());
    subcardXsModel2 = createModel(context, () => SubcardXsModel());
    subcardXsModel3 = createModel(context, () => SubcardXsModel());
    subcardSmallRepsModel = createModel(context, () => SubcardSmallRepsModel());
    subcardXsActionSelectionNoBgModel =
        createModel(context, () => SubcardXsActionSelectionNoBgModel());
    subcardXlSetsModel = createModel(context, () => SubcardXlSetsModel());
    sliderProgressBarWithLabelModel =
        createModel(context, () => SliderProgressBarWithLabelModel());
  }

  @override
  void dispose() {
    subcardMedPlanListModels.dispose();
    subcardXlWaterSettingsModel.dispose();
    subcardXsModel1.dispose();
    subcardXsModel2.dispose();
    subcardXsModel3.dispose();
    subcardSmallRepsModel.dispose();
    subcardXsActionSelectionNoBgModel.dispose();
    subcardXlSetsModel.dispose();
    sliderProgressBarWithLabelModel.dispose();
  }
}

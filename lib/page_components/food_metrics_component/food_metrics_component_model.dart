import '/components/diary_subcontent_food_list/diary_subcontent_food_list_widget.dart';
import '/components/food_metrics_header/food_metrics_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'food_metrics_component_widget.dart' show FoodMetricsComponentWidget;
import 'package:whitelableapp_components_library_zjscap/cards/useful_tip_metrics_card/useful_tip_metrics_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/graphs/bar_graph/bar_graph_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/headers/calendar_header/calendar_header_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/tabs/tab/tab_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';

class FoodMetricsComponentModel
    extends FlutterFlowModel<FoodMetricsComponentWidget> {
  ///  Local state fields for this component.

  List<String> metricTabs = [
    'Diary',
    'Food Ratings',
    'Macronutrients',
    'Micronutrients',
    'Calories'
  ];
  void addToMetricTabs(String item) => metricTabs.add(item);
  void removeFromMetricTabs(String item) => metricTabs.remove(item);
  void removeAtIndexFromMetricTabs(int index) => metricTabs.removeAt(index);
  void insertAtIndexInMetricTabs(int index, String item) =>
      metricTabs.insert(index, item);
  void updateMetricTabsAtIndex(int index, Function(String) updateFn) =>
      metricTabs[index] = updateFn(metricTabs[index]);

  String selectedFormattedDateRange = '01 SEP - 30 SEP';

  List<double> sampleXAxisValue = [1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0];
  void addToSampleXAxisValue(double item) => sampleXAxisValue.add(item);
  void removeFromSampleXAxisValue(double item) => sampleXAxisValue.remove(item);
  void removeAtIndexFromSampleXAxisValue(int index) =>
      sampleXAxisValue.removeAt(index);
  void insertAtIndexInSampleXAxisValue(int index, double item) =>
      sampleXAxisValue.insert(index, item);
  void updateSampleXAxisValueAtIndex(int index, Function(double) updateFn) =>
      sampleXAxisValue[index] = updateFn(sampleXAxisValue[index]);

  List<double> sampleYAxisValue = [75.0, 73.0, 70.0, 55.0, 32.0, 90.0, 67.0];
  void addToSampleYAxisValue(double item) => sampleYAxisValue.add(item);
  void removeFromSampleYAxisValue(double item) => sampleYAxisValue.remove(item);
  void removeAtIndexFromSampleYAxisValue(int index) =>
      sampleYAxisValue.removeAt(index);
  void insertAtIndexInSampleYAxisValue(int index, double item) =>
      sampleYAxisValue.insert(index, item);
  void updateSampleYAxisValueAtIndex(int index, Function(double) updateFn) =>
      sampleYAxisValue[index] = updateFn(sampleYAxisValue[index]);

  List<String> sampleYAxisLabels = ['100', '75', '50', '25', '0'];
  void addToSampleYAxisLabels(String item) => sampleYAxisLabels.add(item);
  void removeFromSampleYAxisLabels(String item) =>
      sampleYAxisLabels.remove(item);
  void removeAtIndexFromSampleYAxisLabels(int index) =>
      sampleYAxisLabels.removeAt(index);
  void insertAtIndexInSampleYAxisLabels(int index, String item) =>
      sampleYAxisLabels.insert(index, item);
  void updateSampleYAxisLabelsAtIndex(int index, Function(String) updateFn) =>
      sampleYAxisLabels[index] = updateFn(sampleYAxisLabels[index]);

  List<double> sampleYAxisValue2 = [85.0, 0.0, 0.0, 67.0, 34.0, 0.0, 100.0];
  void addToSampleYAxisValue2(double item) => sampleYAxisValue2.add(item);
  void removeFromSampleYAxisValue2(double item) =>
      sampleYAxisValue2.remove(item);
  void removeAtIndexFromSampleYAxisValue2(int index) =>
      sampleYAxisValue2.removeAt(index);
  void insertAtIndexInSampleYAxisValue2(int index, double item) =>
      sampleYAxisValue2.insert(index, item);
  void updateSampleYAxisValue2AtIndex(int index, Function(double) updateFn) =>
      sampleYAxisValue2[index] = updateFn(sampleYAxisValue2[index]);

  List<String> weekString = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  void addToWeekString(String item) => weekString.add(item);
  void removeFromWeekString(String item) => weekString.remove(item);
  void removeAtIndexFromWeekString(int index) => weekString.removeAt(index);
  void insertAtIndexInWeekString(int index, String item) =>
      weekString.insert(index, item);
  void updateWeekStringAtIndex(int index, Function(String) updateFn) =>
      weekString[index] = updateFn(weekString[index]);

  List<double> sampleYAxisValue3 = [100.0, 80.0, 90.0, 0.0, 100.0, 0.0, 0.0];
  void addToSampleYAxisValue3(double item) => sampleYAxisValue3.add(item);
  void removeFromSampleYAxisValue3(double item) =>
      sampleYAxisValue3.remove(item);
  void removeAtIndexFromSampleYAxisValue3(int index) =>
      sampleYAxisValue3.removeAt(index);
  void insertAtIndexInSampleYAxisValue3(int index, double item) =>
      sampleYAxisValue3.insert(index, item);
  void updateSampleYAxisValue3AtIndex(int index, Function(double) updateFn) =>
      sampleYAxisValue3[index] = updateFn(sampleYAxisValue3[index]);

  String selectedTab = 'Food Ratings';

  String? selectedStartingDate;

  String? selectedEndingDate;

  dynamic micronutrientsData;

  bool? isCarbsScheduleDataVisible = false;

  ///  State fields for stateful widgets in this component.

  // Model for FoodMetricsHeader component.
  late FoodMetricsHeaderModel foodMetricsHeaderModel;
  // Model for tab component.
  late whitelableapp_components_library_zjscap.TabModel tabModel;
  // Model for daterange_calendar_header.
  late whitelableapp_components_library_zjscap.CalendarHeaderModel
      daterangeCalendarHeaderModel1;
  // Model for bar_graph component.
  late whitelableapp_components_library_zjscap.BarGraphModel barGraphModel1;
  // Model for diary_subcontent_food_list component.
  late DiarySubcontentFoodListModel diarySubcontentFoodListModel;
  // Model for useful_tip_metrics_card component.
  late whitelableapp_components_library_zjscap.UsefulTipMetricsCardModel
      usefulTipMetricsCardModel1;
  // Model for daterange_calendar_header.
  late whitelableapp_components_library_zjscap.CalendarHeaderModel
      daterangeCalendarHeaderModel2;
  // Model for bar_graph component.
  late whitelableapp_components_library_zjscap.BarGraphModel barGraphModel2;
  // Model for bar_graph component.
  late whitelableapp_components_library_zjscap.BarGraphModel barGraphModel3;
  // Model for useful_tip_metrics_card component.
  late whitelableapp_components_library_zjscap.UsefulTipMetricsCardModel
      usefulTipMetricsCardModel2;
  // Model for daterange_calendar_header.
  late whitelableapp_components_library_zjscap.CalendarHeaderModel
      daterangeCalendarHeaderModel3;
  // Model for useful_tip_metrics_card component.
  late whitelableapp_components_library_zjscap.UsefulTipMetricsCardModel
      usefulTipMetricsCardModel3;
  // Model for daterange_calendar_header.
  late whitelableapp_components_library_zjscap.CalendarHeaderModel
      daterangeCalendarHeaderModel4;
  // Model for bar_graph component.
  late whitelableapp_components_library_zjscap.BarGraphModel barGraphModel4;
  // Model for useful_tip_metrics_card component.
  late whitelableapp_components_library_zjscap.UsefulTipMetricsCardModel
      usefulTipMetricsCardModel4;

  @override
  void initState(BuildContext context) {
    foodMetricsHeaderModel =
        createModel(context, () => FoodMetricsHeaderModel());
    tabModel = whitelableapp_components_library_zjscap_util.createModel(
        context, () => whitelableapp_components_library_zjscap.TabModel());
    daterangeCalendarHeaderModel1 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.CalendarHeaderModel());
    barGraphModel1 = whitelableapp_components_library_zjscap_util.createModel(
        context, () => whitelableapp_components_library_zjscap.BarGraphModel());
    diarySubcontentFoodListModel =
        createModel(context, () => DiarySubcontentFoodListModel());
    usefulTipMetricsCardModel1 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .UsefulTipMetricsCardModel());
    daterangeCalendarHeaderModel2 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.CalendarHeaderModel());
    barGraphModel2 = whitelableapp_components_library_zjscap_util.createModel(
        context, () => whitelableapp_components_library_zjscap.BarGraphModel());
    barGraphModel3 = whitelableapp_components_library_zjscap_util.createModel(
        context, () => whitelableapp_components_library_zjscap.BarGraphModel());
    usefulTipMetricsCardModel2 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .UsefulTipMetricsCardModel());
    daterangeCalendarHeaderModel3 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.CalendarHeaderModel());
    usefulTipMetricsCardModel3 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .UsefulTipMetricsCardModel());
    daterangeCalendarHeaderModel4 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.CalendarHeaderModel());
    barGraphModel4 = whitelableapp_components_library_zjscap_util.createModel(
        context, () => whitelableapp_components_library_zjscap.BarGraphModel());
    usefulTipMetricsCardModel4 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .UsefulTipMetricsCardModel());
  }

  @override
  void dispose() {
    foodMetricsHeaderModel.dispose();
    tabModel.dispose();
    daterangeCalendarHeaderModel1.dispose();
    barGraphModel1.dispose();
    diarySubcontentFoodListModel.dispose();
    usefulTipMetricsCardModel1.dispose();
    daterangeCalendarHeaderModel2.dispose();
    barGraphModel2.dispose();
    barGraphModel3.dispose();
    usefulTipMetricsCardModel2.dispose();
    daterangeCalendarHeaderModel3.dispose();
    usefulTipMetricsCardModel3.dispose();
    daterangeCalendarHeaderModel4.dispose();
    barGraphModel4.dispose();
    usefulTipMetricsCardModel4.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/graphs/bar_graph/bar_graph_widget.dart';
import '/graphs/line_graph/line_graph_widget.dart';
import '/graphs/pie_chart/pie_chart_widget.dart';
import '/graphs/rating_list_item/rating_list_item_widget.dart';
import '/graphs/star_rating/star_rating_widget.dart';
import '/graphs/stats/stats_widget.dart';
import 'dart:ui';
import 'graph_test_page_widget.dart' show GraphTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class GraphTestPageModel extends FlutterFlowModel<GraphTestPageWidget> {
  ///  Local state fields for this page.

  List<String> weekString = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  void addToWeekString(String item) => weekString.add(item);
  void removeFromWeekString(String item) => weekString.remove(item);
  void removeAtIndexFromWeekString(int index) => weekString.removeAt(index);
  void insertAtIndexInWeekString(int index, String item) =>
      weekString.insert(index, item);
  void updateWeekStringAtIndex(int index, Function(String) updateFn) =>
      weekString[index] = updateFn(weekString[index]);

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

  List<double> sampleXAxisValue = [1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0];
  void addToSampleXAxisValue(double item) => sampleXAxisValue.add(item);
  void removeFromSampleXAxisValue(double item) => sampleXAxisValue.remove(item);
  void removeAtIndexFromSampleXAxisValue(int index) =>
      sampleXAxisValue.removeAt(index);
  void insertAtIndexInSampleXAxisValue(int index, double item) =>
      sampleXAxisValue.insert(index, item);
  void updateSampleXAxisValueAtIndex(int index, Function(double) updateFn) =>
      sampleXAxisValue[index] = updateFn(sampleXAxisValue[index]);

  List<double> sampleYAxisValue = [75.0, 73.0, 70.0, 55.0, 73.0, 80.0, 73.0];
  void addToSampleYAxisValue(double item) => sampleYAxisValue.add(item);
  void removeFromSampleYAxisValue(double item) => sampleYAxisValue.remove(item);
  void removeAtIndexFromSampleYAxisValue(int index) =>
      sampleYAxisValue.removeAt(index);
  void insertAtIndexInSampleYAxisValue(int index, double item) =>
      sampleYAxisValue.insert(index, item);
  void updateSampleYAxisValueAtIndex(int index, Function(double) updateFn) =>
      sampleYAxisValue[index] = updateFn(sampleYAxisValue[index]);

  List<double> sampleYAxisValue2 = [85.0, 0.0, 0.0, 77.0, 78.0, 0.0, 100.0];
  void addToSampleYAxisValue2(double item) => sampleYAxisValue2.add(item);
  void removeFromSampleYAxisValue2(double item) =>
      sampleYAxisValue2.remove(item);
  void removeAtIndexFromSampleYAxisValue2(int index) =>
      sampleYAxisValue2.removeAt(index);
  void insertAtIndexInSampleYAxisValue2(int index, double item) =>
      sampleYAxisValue2.insert(index, item);
  void updateSampleYAxisValue2AtIndex(int index, Function(double) updateFn) =>
      sampleYAxisValue2[index] = updateFn(sampleYAxisValue2[index]);

  List<double> sampleYAxisValue3 = [100.0, 80.0, 100.0, 0.0, 100.0, 0.0, 0.0];
  void addToSampleYAxisValue3(double item) => sampleYAxisValue3.add(item);
  void removeFromSampleYAxisValue3(double item) =>
      sampleYAxisValue3.remove(item);
  void removeAtIndexFromSampleYAxisValue3(int index) =>
      sampleYAxisValue3.removeAt(index);
  void insertAtIndexInSampleYAxisValue3(int index, double item) =>
      sampleYAxisValue3.insert(index, item);
  void updateSampleYAxisValue3AtIndex(int index, Function(double) updateFn) =>
      sampleYAxisValue3[index] = updateFn(sampleYAxisValue3[index]);

  List<double> samplePieChatValue = [60.0, 10.0, 30.0];
  void addToSamplePieChatValue(double item) => samplePieChatValue.add(item);
  void removeFromSamplePieChatValue(double item) =>
      samplePieChatValue.remove(item);
  void removeAtIndexFromSamplePieChatValue(int index) =>
      samplePieChatValue.removeAt(index);
  void insertAtIndexInSamplePieChatValue(int index, double item) =>
      samplePieChatValue.insert(index, item);
  void updateSamplePieChatValueAtIndex(int index, Function(double) updateFn) =>
      samplePieChatValue[index] = updateFn(samplePieChatValue[index]);

  ///  State fields for stateful widgets in this page.

  // Model for line_graph component.
  late LineGraphModel lineGraphModel;
  // Model for bar_graph component.
  late BarGraphModel barGraphModel;
  // Model for pie_chart component.
  late PieChartModel pieChartModel;
  // Model for stats component.
  late StatsModel statsModel1;
  // Model for stats component.
  late StatsModel statsModel2;
  // Model for rating_list_item component.
  late RatingListItemModel ratingListItemModel1;
  // Model for rating_list_item component.
  late RatingListItemModel ratingListItemModel2;
  // Model for star_rating component.
  late StarRatingModel starRatingModel1;
  // Model for star_rating component.
  late StarRatingModel starRatingModel2;

  @override
  void initState(BuildContext context) {
    lineGraphModel = createModel(context, () => LineGraphModel());
    barGraphModel = createModel(context, () => BarGraphModel());
    pieChartModel = createModel(context, () => PieChartModel());
    statsModel1 = createModel(context, () => StatsModel());
    statsModel2 = createModel(context, () => StatsModel());
    ratingListItemModel1 = createModel(context, () => RatingListItemModel());
    ratingListItemModel2 = createModel(context, () => RatingListItemModel());
    starRatingModel1 = createModel(context, () => StarRatingModel());
    starRatingModel2 = createModel(context, () => StarRatingModel());
  }

  @override
  void dispose() {
    lineGraphModel.dispose();
    barGraphModel.dispose();
    pieChartModel.dispose();
    statsModel1.dispose();
    statsModel2.dispose();
    ratingListItemModel1.dispose();
    ratingListItemModel2.dispose();
    starRatingModel1.dispose();
    starRatingModel2.dispose();
  }
}

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'food_chrono_component_widget.dart' show FoodChronoComponentWidget;
import 'package:flutter/material.dart';

class FoodChronoComponentModel
    extends FlutterFlowModel<FoodChronoComponentWidget> {
  ///  Local state fields for this component.

  List<dynamic> dataList = [];
  void addToDataList(dynamic item) => dataList.add(item);
  void removeFromDataList(dynamic item) => dataList.remove(item);
  void removeAtIndexFromDataList(int index) => dataList.removeAt(index);
  void insertAtIndexInDataList(int index, dynamic item) =>
      dataList.insert(index, item);
  void updateDataListAtIndex(int index, Function(dynamic) updateFn) =>
      dataList[index] = updateFn(dataList[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - API (Get Best Times For User)] action in FoodChronoComponent widget.
  ApiCallResponse? bestTimesResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

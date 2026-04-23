import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'slider_moods_widget.dart' show SliderMoodsWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SliderMoodsModel extends FlutterFlowModel<SliderMoodsWidget> {
  ///  Local state fields for this component.

  double currentValue = 1.0;

  List<dynamic> currentItems = [];
  void addToCurrentItems(dynamic item) => currentItems.add(item);
  void removeFromCurrentItems(dynamic item) => currentItems.remove(item);
  void removeAtIndexFromCurrentItems(int index) => currentItems.removeAt(index);
  void insertAtIndexInCurrentItems(int index, dynamic item) =>
      currentItems.insert(index, item);
  void updateCurrentItemsAtIndex(int index, Function(dynamic) updateFn) =>
      currentItems[index] = updateFn(currentItems[index]);

  ///  State fields for stateful widgets in this component.

  // State field(s) for Slider widget.
  double? sliderValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

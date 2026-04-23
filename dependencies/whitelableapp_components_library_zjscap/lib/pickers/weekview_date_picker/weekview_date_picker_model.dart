import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'weekview_date_picker_widget.dart' show WeekviewDatePickerWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class WeekviewDatePickerModel
    extends FlutterFlowModel<WeekviewDatePickerWidget> {
  ///  Local state fields for this component.

  List<String> label = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  void addToLabel(String item) => label.add(item);
  void removeFromLabel(String item) => label.remove(item);
  void removeAtIndexFromLabel(int index) => label.removeAt(index);
  void insertAtIndexInLabel(int index, String item) =>
      label.insert(index, item);
  void updateLabelAtIndex(int index, Function(String) updateFn) =>
      label[index] = updateFn(label[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

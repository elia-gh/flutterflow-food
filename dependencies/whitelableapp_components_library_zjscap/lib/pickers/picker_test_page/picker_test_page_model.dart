import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pickers/date_picker/date_picker_widget.dart';
import '/pickers/weekview_date_picker/weekview_date_picker_widget.dart';
import 'dart:ui';
import 'picker_test_page_widget.dart' show PickerTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class PickerTestPageModel extends FlutterFlowModel<PickerTestPageWidget> {
  ///  Local state fields for this page.

  List<String> dates = ['1', '2', '3', '4', '5', '6', '7'];
  void addToDates(String item) => dates.add(item);
  void removeFromDates(String item) => dates.remove(item);
  void removeAtIndexFromDates(int index) => dates.removeAt(index);
  void insertAtIndexInDates(int index, String item) =>
      dates.insert(index, item);
  void updateDatesAtIndex(int index, Function(String) updateFn) =>
      dates[index] = updateFn(dates[index]);

  String? selectedDate;

  ///  State fields for stateful widgets in this page.

  // Model for weekview_date_picker component.
  late WeekviewDatePickerModel weekviewDatePickerModel;

  @override
  void initState(BuildContext context) {
    weekviewDatePickerModel =
        createModel(context, () => WeekviewDatePickerModel());
  }

  @override
  void dispose() {
    weekviewDatePickerModel.dispose();
  }
}

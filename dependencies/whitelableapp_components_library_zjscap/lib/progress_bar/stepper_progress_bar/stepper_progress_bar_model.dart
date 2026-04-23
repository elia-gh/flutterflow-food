import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'stepper_progress_bar_widget.dart' show StepperProgressBarWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StepperProgressBarModel
    extends FlutterFlowModel<StepperProgressBarWidget> {
  ///  Local state fields for this component.

  List<int> stepsList = [];
  void addToStepsList(int item) => stepsList.add(item);
  void removeFromStepsList(int item) => stepsList.remove(item);
  void removeAtIndexFromStepsList(int index) => stepsList.removeAt(index);
  void insertAtIndexInStepsList(int index, int item) =>
      stepsList.insert(index, item);
  void updateStepsListAtIndex(int index, Function(int) updateFn) =>
      stepsList[index] = updateFn(stepsList[index]);

  int? loopIncrement = 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

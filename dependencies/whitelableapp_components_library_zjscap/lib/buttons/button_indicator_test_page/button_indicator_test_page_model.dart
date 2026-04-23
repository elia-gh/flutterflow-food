import '/buttons/button_indicator/button_indicator_widget.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'button_indicator_test_page_widget.dart'
    show ButtonIndicatorTestPageWidget;
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ButtonIndicatorTestPageModel
    extends FlutterFlowModel<ButtonIndicatorTestPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Timer widget.
  final timerInitialTimeMs = 19000;
  int timerMilliseconds = 19000;
  String timerValue = StopWatchTimer.getDisplayTime(
    19000,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  // Model for button_indicator component.
  late ButtonIndicatorModel buttonIndicatorModel;

  @override
  void initState(BuildContext context) {
    buttonIndicatorModel = createModel(context, () => ButtonIndicatorModel());
  }

  @override
  void dispose() {
    timerController.dispose();
    buttonIndicatorModel.dispose();
  }
}

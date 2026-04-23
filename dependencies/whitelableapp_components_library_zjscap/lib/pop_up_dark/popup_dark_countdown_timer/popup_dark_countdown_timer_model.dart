import '/buttons/button_indicator/button_indicator_widget.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/stepper_progress_bar/stepper_progress_bar_widget.dart';
import 'dart:ui';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'popup_dark_countdown_timer_widget.dart'
    show PopupDarkCountdownTimerWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class PopupDarkCountdownTimerModel
    extends FlutterFlowModel<PopupDarkCountdownTimerWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Timer widget.
  final timerInitialTimeMs = 0;
  int timerMilliseconds = 0;
  String timerValue = StopWatchTimer.getDisplayTime(
    0,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController timerController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  // Model for button_indicator component.
  late ButtonIndicatorModel buttonIndicatorModel;
  // Model for stepper_progress_bar component.
  late StepperProgressBarModel stepperProgressBarModel;

  @override
  void initState(BuildContext context) {
    buttonIndicatorModel = createModel(context, () => ButtonIndicatorModel());
    stepperProgressBarModel =
        createModel(context, () => StepperProgressBarModel());
  }

  @override
  void dispose() {
    timerController.dispose();
    buttonIndicatorModel.dispose();
    stepperProgressBarModel.dispose();
  }
}

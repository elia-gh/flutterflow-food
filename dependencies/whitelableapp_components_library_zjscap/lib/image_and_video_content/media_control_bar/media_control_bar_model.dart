import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'media_control_bar_widget.dart' show MediaControlBarWidget;
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class MediaControlBarModel extends FlutterFlowModel<MediaControlBarWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for currentTime widget.
  final currentTimeInitialTimeMs = 0;
  int currentTimeMilliseconds = 0;
  String currentTimeValue = StopWatchTimer.getDisplayTime(
    0,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController currentTimeController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  // State field(s) for totalDuration widget.
  final totalDurationInitialTimeMs = 0;
  int totalDurationMilliseconds = 0;
  String totalDurationValue = StopWatchTimer.getDisplayTime(
    0,
    hours: false,
    milliSecond: false,
  );
  FlutterFlowTimerController totalDurationController =
      FlutterFlowTimerController(StopWatchTimer(mode: StopWatchMode.countDown));

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    currentTimeController.dispose();
    totalDurationController.dispose();
  }
}

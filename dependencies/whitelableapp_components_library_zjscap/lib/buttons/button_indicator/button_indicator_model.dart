import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/instant_timer.dart';
import 'button_indicator_widget.dart' show ButtonIndicatorWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class ButtonIndicatorModel extends FlutterFlowModel<ButtonIndicatorWidget> {
  ///  Local state fields for this component.

  String indicatorStatus = 'isPaused';

  double? totalSeconds = 0.0;

  double? remainingSeconds = 0.0;

  double? progressValue = 1.0;

  ///  State fields for stateful widgets in this component.

  InstantTimer? instantTimer;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    instantTimer?.cancel();
  }
}

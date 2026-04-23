import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'sleep_goal_widget.dart' show SleepGoalWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class SleepGoalModel extends FlutterFlowModel<SleepGoalWidget> {
  ///  Local state fields for this component.

  dynamic data;

  ///  State fields for stateful widgets in this component.

  // Model for icon_button component.
  late IconButtonModel iconButtonModel;

  @override
  void initState(BuildContext context) {
    iconButtonModel = createModel(context, () => IconButtonModel());
  }

  @override
  void dispose() {
    iconButtonModel.dispose();
  }
}

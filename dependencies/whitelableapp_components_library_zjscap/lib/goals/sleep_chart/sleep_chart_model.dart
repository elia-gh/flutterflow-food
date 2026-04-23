import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'sleep_chart_widget.dart' show SleepChartWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SleepChartModel extends FlutterFlowModel<SleepChartWidget> {
  ///  Local state fields for this component.

  dynamic data;

  ///  State fields for stateful widgets in this component.

  // Model for icon_button component.
  late IconButtonModel iconButtonModel1;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel2;

  @override
  void initState(BuildContext context) {
    iconButtonModel1 = createModel(context, () => IconButtonModel());
    iconButtonModel2 = createModel(context, () => IconButtonModel());
  }

  @override
  void dispose() {
    iconButtonModel1.dispose();
    iconButtonModel2.dispose();
  }
}

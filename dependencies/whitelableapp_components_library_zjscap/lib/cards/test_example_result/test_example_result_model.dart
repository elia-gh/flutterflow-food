import '/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'test_example_result_widget.dart' show TestExampleResultWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TestExampleResultModel extends FlutterFlowModel<TestExampleResultWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Secondary_button_round component.
  late SecondaryButtonRoundModel secondaryButtonRoundModel;

  @override
  void initState(BuildContext context) {
    secondaryButtonRoundModel =
        createModel(context, () => SecondaryButtonRoundModel());
  }

  @override
  void dispose() {
    secondaryButtonRoundModel.dispose();
  }
}

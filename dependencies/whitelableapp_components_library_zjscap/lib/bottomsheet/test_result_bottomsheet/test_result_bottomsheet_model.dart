import '/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'test_result_bottomsheet_widget.dart' show TestResultBottomsheetWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class TestResultBottomsheetModel
    extends FlutterFlowModel<TestResultBottomsheetWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Secondary_button_round component.
  late SecondaryButtonRoundModel secondaryButtonRoundModel1;
  // Model for Secondary_button_round component.
  late SecondaryButtonRoundModel secondaryButtonRoundModel2;

  @override
  void initState(BuildContext context) {
    secondaryButtonRoundModel1 =
        createModel(context, () => SecondaryButtonRoundModel());
    secondaryButtonRoundModel2 =
        createModel(context, () => SecondaryButtonRoundModel());
  }

  @override
  void dispose() {
    secondaryButtonRoundModel1.dispose();
    secondaryButtonRoundModel2.dispose();
  }
}

import '/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/stepper_progress_bar/stepper_progress_bar_widget.dart';
import 'dart:ui';
import 'stepper_progress_header_widget.dart' show StepperProgressHeaderWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StepperProgressHeaderModel
    extends FlutterFlowModel<StepperProgressHeaderWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Secondary_button_round component.
  late SecondaryButtonRoundModel secondaryButtonRoundModel1;
  // Model for stepper_progress_bar component.
  late StepperProgressBarModel stepperProgressBarModel;
  // Model for Secondary_button_round component.
  late SecondaryButtonRoundModel secondaryButtonRoundModel2;

  @override
  void initState(BuildContext context) {
    secondaryButtonRoundModel1 =
        createModel(context, () => SecondaryButtonRoundModel());
    stepperProgressBarModel =
        createModel(context, () => StepperProgressBarModel());
    secondaryButtonRoundModel2 =
        createModel(context, () => SecondaryButtonRoundModel());
  }

  @override
  void dispose() {
    secondaryButtonRoundModel1.dispose();
    stepperProgressBarModel.dispose();
    secondaryButtonRoundModel2.dispose();
  }
}

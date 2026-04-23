import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/slider_progress_bar/slider_progress_bar_widget.dart';
import '/progress_bar/slider_progress_bar_with_label/slider_progress_bar_with_label_widget.dart';
import '/progress_bar/stepper_progress_bar/stepper_progress_bar_widget.dart';
import 'dart:ui';
import 'progress_bar_test_page_widget.dart' show ProgressBarTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProgressBarTestPageModel
    extends FlutterFlowModel<ProgressBarTestPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for slider_progress_bar component.
  late SliderProgressBarModel sliderProgressBarModel;
  // Model for slider_progress_bar_with_label component.
  late SliderProgressBarWithLabelModel sliderProgressBarWithLabelModel;
  // Model for stepper_progress_bar component.
  late StepperProgressBarModel stepperProgressBarModel;

  @override
  void initState(BuildContext context) {
    sliderProgressBarModel =
        createModel(context, () => SliderProgressBarModel());
    sliderProgressBarWithLabelModel =
        createModel(context, () => SliderProgressBarWithLabelModel());
    stepperProgressBarModel =
        createModel(context, () => StepperProgressBarModel());
  }

  @override
  void dispose() {
    sliderProgressBarModel.dispose();
    sliderProgressBarWithLabelModel.dispose();
    stepperProgressBarModel.dispose();
  }
}

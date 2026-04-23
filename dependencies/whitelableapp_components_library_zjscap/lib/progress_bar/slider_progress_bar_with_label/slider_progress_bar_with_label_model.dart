import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/slider_progress_bar/slider_progress_bar_widget.dart';
import 'dart:ui';
import 'slider_progress_bar_with_label_widget.dart'
    show SliderProgressBarWithLabelWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SliderProgressBarWithLabelModel
    extends FlutterFlowModel<SliderProgressBarWithLabelWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for slider_progress_bar component.
  late SliderProgressBarModel sliderProgressBarModel;

  @override
  void initState(BuildContext context) {
    sliderProgressBarModel =
        createModel(context, () => SliderProgressBarModel());
  }

  @override
  void dispose() {
    sliderProgressBarModel.dispose();
  }
}

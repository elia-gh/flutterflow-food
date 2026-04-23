import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/slider_progress_bar_with_label/slider_progress_bar_with_label_widget.dart';
import 'dart:ui';
import 'subcard_xs_progress_bar_widget.dart' show SubcardXsProgressBarWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SubcardXsProgressBarModel
    extends FlutterFlowModel<SubcardXsProgressBarWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for slider_progress_bar_with_label component.
  late SliderProgressBarWithLabelModel sliderProgressBarWithLabelModel;

  @override
  void initState(BuildContext context) {
    sliderProgressBarWithLabelModel =
        createModel(context, () => SliderProgressBarWithLabelModel());
  }

  @override
  void dispose() {
    sliderProgressBarWithLabelModel.dispose();
  }
}

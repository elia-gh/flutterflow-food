import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/list_arrow_icon_test/list_arrow_icon_test_widget.dart';
import '/progress_bar/progress_bar_confidence_rating/progress_bar_confidence_rating_widget.dart';
import 'dart:ui';
import 'confidence_rating_bottomsheet_widget.dart'
    show ConfidenceRatingBottomsheetWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ConfidenceRatingBottomsheetModel
    extends FlutterFlowModel<ConfidenceRatingBottomsheetWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for progress_bar_confidence_rating component.
  late ProgressBarConfidenceRatingModel progressBarConfidenceRatingModel;
  // Models for list_arrow_icon_test dynamic component.
  late FlutterFlowDynamicModels<ListArrowIconTestModel> listArrowIconTestModels;

  @override
  void initState(BuildContext context) {
    progressBarConfidenceRatingModel =
        createModel(context, () => ProgressBarConfidenceRatingModel());
    listArrowIconTestModels =
        FlutterFlowDynamicModels(() => ListArrowIconTestModel());
  }

  @override
  void dispose() {
    progressBarConfidenceRatingModel.dispose();
    listArrowIconTestModels.dispose();
  }
}

import '/buttons/button/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'chip_selection_a_i_survey_widget.dart' show ChipSelectionAISurveyWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChipSelectionAISurveyModel
    extends FlutterFlowModel<ChipSelectionAISurveyWidget> {
  ///  Local state fields for this component.

  String selectedChip = '';

  ///  State fields for stateful widgets in this component.

  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel1;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel2;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel3;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel4;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel5;

  @override
  void initState(BuildContext context) {
    primaryButtonModel1 = createModel(context, () => PrimaryButtonModel());
    primaryButtonModel2 = createModel(context, () => PrimaryButtonModel());
    primaryButtonModel3 = createModel(context, () => PrimaryButtonModel());
    primaryButtonModel4 = createModel(context, () => PrimaryButtonModel());
    primaryButtonModel5 = createModel(context, () => PrimaryButtonModel());
  }

  @override
  void dispose() {
    primaryButtonModel1.dispose();
    primaryButtonModel2.dispose();
    primaryButtonModel3.dispose();
    primaryButtonModel4.dispose();
    primaryButtonModel5.dispose();
  }
}

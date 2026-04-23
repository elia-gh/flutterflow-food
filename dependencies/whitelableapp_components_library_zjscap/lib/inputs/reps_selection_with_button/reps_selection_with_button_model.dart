import '/buttons/button/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/inputs/custom_dropdown_selection/custom_dropdown_selection_widget.dart';
import 'dart:ui';
import 'reps_selection_with_button_widget.dart'
    show RepsSelectionWithButtonWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RepsSelectionWithButtonModel
    extends FlutterFlowModel<RepsSelectionWithButtonWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for CustomDropdownSelection component.
  late CustomDropdownSelectionModel customDropdownSelectionModel;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;

  @override
  void initState(BuildContext context) {
    customDropdownSelectionModel =
        createModel(context, () => CustomDropdownSelectionModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
  }

  @override
  void dispose() {
    customDropdownSelectionModel.dispose();
    primaryButtonModel.dispose();
  }
}

import '/badges/card_status_badge/card_status_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'exercises_column_card_widget.dart' show ExercisesColumnCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ExercisesColumnCardModel
    extends FlutterFlowModel<ExercisesColumnCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for card_status_badge component.
  late CardStatusBadgeModel cardStatusBadgeModel;

  @override
  void initState(BuildContext context) {
    cardStatusBadgeModel = createModel(context, () => CardStatusBadgeModel());
  }

  @override
  void dispose() {
    cardStatusBadgeModel.dispose();
  }
}

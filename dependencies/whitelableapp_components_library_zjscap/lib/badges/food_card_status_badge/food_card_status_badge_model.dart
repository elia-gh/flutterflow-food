import '/badges/circle_badge_percentage/circle_badge_percentage_widget.dart';
import '/badges/status_badge_colored_bg/status_badge_colored_bg_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'food_card_status_badge_widget.dart' show FoodCardStatusBadgeWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FoodCardStatusBadgeModel
    extends FlutterFlowModel<FoodCardStatusBadgeWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for circle_badge_percentage component.
  late CircleBadgePercentageModel circleBadgePercentageModel;
  // Model for status_badge_colored_bg component.
  late StatusBadgeColoredBgModel statusBadgeColoredBgModel;

  @override
  void initState(BuildContext context) {
    circleBadgePercentageModel =
        createModel(context, () => CircleBadgePercentageModel());
    statusBadgeColoredBgModel =
        createModel(context, () => StatusBadgeColoredBgModel());
  }

  @override
  void dispose() {
    circleBadgePercentageModel.dispose();
    statusBadgeColoredBgModel.dispose();
  }
}

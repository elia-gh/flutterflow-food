import '/badges/circle_badge_percentage/circle_badge_percentage_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'goals_list_item_widget.dart' show GoalsListItemWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class GoalsListItemModel extends FlutterFlowModel<GoalsListItemWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for circle_badge_percentage component.
  late CircleBadgePercentageModel circleBadgePercentageModel;

  @override
  void initState(BuildContext context) {
    circleBadgePercentageModel =
        createModel(context, () => CircleBadgePercentageModel());
  }

  @override
  void dispose() {
    circleBadgePercentageModel.dispose();
  }
}

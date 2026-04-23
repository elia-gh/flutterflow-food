import '/badges/circle_badge_percentage/circle_badge_percentage_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'small_list_card_widget.dart' show SmallListCardWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SmallListCardModel extends FlutterFlowModel<SmallListCardWidget> {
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

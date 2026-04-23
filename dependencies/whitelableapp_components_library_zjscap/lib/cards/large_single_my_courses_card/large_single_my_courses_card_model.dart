import '/badges/dot_badge_dynamic_color/dot_badge_dynamic_color_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'large_single_my_courses_card_widget.dart'
    show LargeSingleMyCoursesCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class LargeSingleMyCoursesCardModel
    extends FlutterFlowModel<LargeSingleMyCoursesCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for dot_badge_dynamic_color component.
  late DotBadgeDynamicColorModel dotBadgeDynamicColorModel;
  // Model for Secondary_button component.
  late SecondaryButtonModel secondaryButtonModel;

  @override
  void initState(BuildContext context) {
    dotBadgeDynamicColorModel =
        createModel(context, () => DotBadgeDynamicColorModel());
    secondaryButtonModel = createModel(context, () => SecondaryButtonModel());
  }

  @override
  void dispose() {
    dotBadgeDynamicColorModel.dispose();
    secondaryButtonModel.dispose();
  }
}

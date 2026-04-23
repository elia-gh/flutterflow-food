import '/badges/status_badge_colored_bg/status_badge_colored_bg_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'photo_comparison_card_widget.dart' show PhotoComparisonCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PhotoComparisonCardModel
    extends FlutterFlowModel<PhotoComparisonCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for status_badge_colored_bg component.
  late StatusBadgeColoredBgModel statusBadgeColoredBgModel1;
  // Model for status_badge_colored_bg component.
  late StatusBadgeColoredBgModel statusBadgeColoredBgModel2;

  @override
  void initState(BuildContext context) {
    statusBadgeColoredBgModel1 =
        createModel(context, () => StatusBadgeColoredBgModel());
    statusBadgeColoredBgModel2 =
        createModel(context, () => StatusBadgeColoredBgModel());
  }

  @override
  void dispose() {
    statusBadgeColoredBgModel1.dispose();
    statusBadgeColoredBgModel2.dispose();
  }
}

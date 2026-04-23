import '/badges/card_status_badge/card_status_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'prep_food_card_widget.dart' show PrepFoodCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PrepFoodCardModel extends FlutterFlowModel<PrepFoodCardWidget> {
  ///  Local state fields for this component.

  bool isFavourite = false;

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

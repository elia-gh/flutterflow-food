import '/badges/card_status_badge/card_status_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'food_single_item_widget.dart' show FoodSingleItemWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FoodSingleItemModel extends FlutterFlowModel<FoodSingleItemWidget> {
  ///  Local state fields for this component.

  bool isFavourite = false;

  bool isFirstTabSelected = false;

  bool isSecondTabSelected = false;

  bool isThirdTabSelected = false;

  bool isFourthTabSelected = false;

  bool isFifthTabSelected = false;

  bool isSixthTabSelected = false;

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

import '/badges/card_status_badge/card_status_badge_widget.dart';
import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'large_single_card_widget.dart' show LargeSingleCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LargeSingleCardModel extends FlutterFlowModel<LargeSingleCardWidget> {
  ///  Local state fields for this component.

  bool isFavourite = false;

  ///  State fields for stateful widgets in this component.

  // Model for card_status_badge component.
  late CardStatusBadgeModel cardStatusBadgeModel;
  // Model for Primary_link_button_dynamic component.
  late PrimaryLinkButtonDynamicModel primaryLinkButtonDynamicModel;

  @override
  void initState(BuildContext context) {
    cardStatusBadgeModel = createModel(context, () => CardStatusBadgeModel());
    primaryLinkButtonDynamicModel =
        createModel(context, () => PrimaryLinkButtonDynamicModel());
  }

  @override
  void dispose() {
    cardStatusBadgeModel.dispose();
    primaryLinkButtonDynamicModel.dispose();
  }
}

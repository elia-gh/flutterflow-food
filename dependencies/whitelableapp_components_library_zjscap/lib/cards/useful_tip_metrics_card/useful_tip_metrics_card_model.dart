import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'useful_tip_metrics_card_widget.dart' show UsefulTipMetricsCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UsefulTipMetricsCardModel
    extends FlutterFlowModel<UsefulTipMetricsCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Primary_link_button_dynamic component.
  late PrimaryLinkButtonDynamicModel primaryLinkButtonDynamicModel;

  @override
  void initState(BuildContext context) {
    primaryLinkButtonDynamicModel =
        createModel(context, () => PrimaryLinkButtonDynamicModel());
  }

  @override
  void dispose() {
    primaryLinkButtonDynamicModel.dispose();
  }
}

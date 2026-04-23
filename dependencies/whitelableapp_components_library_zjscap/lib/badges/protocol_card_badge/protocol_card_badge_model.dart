import '/badges/protocol_circle_badge_percentage/protocol_circle_badge_percentage_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'protocol_card_badge_widget.dart' show ProtocolCardBadgeWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProtocolCardBadgeModel extends FlutterFlowModel<ProtocolCardBadgeWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for protocol_circle_badge_percentage component.
  late ProtocolCircleBadgePercentageModel protocolCircleBadgePercentageModel;

  @override
  void initState(BuildContext context) {
    protocolCircleBadgePercentageModel =
        createModel(context, () => ProtocolCircleBadgePercentageModel());
  }

  @override
  void dispose() {
    protocolCircleBadgePercentageModel.dispose();
  }
}

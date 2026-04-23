import '/badges/protocol_card_badge/protocol_card_badge_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'large_protocol_card_widget.dart' show LargeProtocolCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class LargeProtocolCardModel extends FlutterFlowModel<LargeProtocolCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for icon_button component.
  late IconButtonModel iconButtonModel;
  // Model for protocol_card_badge component.
  late ProtocolCardBadgeModel protocolCardBadgeModel;

  @override
  void initState(BuildContext context) {
    iconButtonModel = createModel(context, () => IconButtonModel());
    protocolCardBadgeModel =
        createModel(context, () => ProtocolCardBadgeModel());
  }

  @override
  void dispose() {
    iconButtonModel.dispose();
    protocolCardBadgeModel.dispose();
  }
}

import '/buttons/button_round/default_button_round_white/default_button_round_white_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'breathwork_card_widget.dart' show BreathworkCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BreathworkCardModel extends FlutterFlowModel<BreathworkCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for default_button_round_white component.
  late DefaultButtonRoundWhiteModel defaultButtonRoundWhiteModel;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel;

  @override
  void initState(BuildContext context) {
    defaultButtonRoundWhiteModel =
        createModel(context, () => DefaultButtonRoundWhiteModel());
    iconButtonModel = createModel(context, () => IconButtonModel());
  }

  @override
  void dispose() {
    defaultButtonRoundWhiteModel.dispose();
    iconButtonModel.dispose();
  }
}

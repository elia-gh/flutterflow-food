import '/buttons/button_round/default_button_round_white/default_button_round_white_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'sets_widget.dart' show SetsWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SetsModel extends FlutterFlowModel<SetsWidget> {
  ///  Local state fields for this component.

  int value = 1;

  ///  State fields for stateful widgets in this component.

  // Model for default_button_round_white component.
  late DefaultButtonRoundWhiteModel defaultButtonRoundWhiteModel1;
  // Model for default_button_round_white component.
  late DefaultButtonRoundWhiteModel defaultButtonRoundWhiteModel2;

  @override
  void initState(BuildContext context) {
    defaultButtonRoundWhiteModel1 =
        createModel(context, () => DefaultButtonRoundWhiteModel());
    defaultButtonRoundWhiteModel2 =
        createModel(context, () => DefaultButtonRoundWhiteModel());
  }

  @override
  void dispose() {
    defaultButtonRoundWhiteModel1.dispose();
    defaultButtonRoundWhiteModel2.dispose();
  }
}

import '/badges/dot_badge_dynamic_color/dot_badge_dynamic_color_widget.dart';
import '/buttons/button_round/tertiary_button_round/tertiary_button_round_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'subcard_xs_widget.dart' show SubcardXsWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SubcardXsModel extends FlutterFlowModel<SubcardXsWidget> {
  ///  Local state fields for this component.

  bool isSelected = false;

  ///  State fields for stateful widgets in this component.

  // Model for dot_badge_dynamic_color component.
  late DotBadgeDynamicColorModel dotBadgeDynamicColorModel;
  // Model for Tertiary_button_round component.
  late TertiaryButtonRoundModel tertiaryButtonRoundModel;

  @override
  void initState(BuildContext context) {
    dotBadgeDynamicColorModel =
        createModel(context, () => DotBadgeDynamicColorModel());
    tertiaryButtonRoundModel =
        createModel(context, () => TertiaryButtonRoundModel());
  }

  @override
  void dispose() {
    dotBadgeDynamicColorModel.dispose();
    tertiaryButtonRoundModel.dispose();
  }
}

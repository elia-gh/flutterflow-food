import '/badges/dot_style_badge_white/dot_style_badge_white_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'medium_list_card_widget.dart' show MediumListCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class MediumListCardModel extends FlutterFlowModel<MediumListCardWidget> {
  ///  Local state fields for this component.

  bool isFavourite = false;

  ///  State fields for stateful widgets in this component.

  // Model for dot_style_badge_white component.
  late DotStyleBadgeWhiteModel dotStyleBadgeWhiteModel;

  @override
  void initState(BuildContext context) {
    dotStyleBadgeWhiteModel =
        createModel(context, () => DotStyleBadgeWhiteModel());
  }

  @override
  void dispose() {
    dotStyleBadgeWhiteModel.dispose();
  }
}

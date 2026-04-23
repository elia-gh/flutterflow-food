import '/badges/dot_badge_dynamic_color/dot_badge_dynamic_color_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'card_with_multiple_image_widget.dart' show CardWithMultipleImageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CardWithMultipleImageModel
    extends FlutterFlowModel<CardWithMultipleImageWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for dot_badge_dynamic_color component.
  late DotBadgeDynamicColorModel dotBadgeDynamicColorModel;

  @override
  void initState(BuildContext context) {
    dotBadgeDynamicColorModel =
        createModel(context, () => DotBadgeDynamicColorModel());
  }

  @override
  void dispose() {
    dotBadgeDynamicColorModel.dispose();
  }
}

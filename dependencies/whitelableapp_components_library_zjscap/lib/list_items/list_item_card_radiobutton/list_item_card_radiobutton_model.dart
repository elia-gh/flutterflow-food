import '/badges/simple_badge_gradient/simple_badge_gradient_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'list_item_card_radiobutton_widget.dart'
    show ListItemCardRadiobuttonWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ListItemCardRadiobuttonModel
    extends FlutterFlowModel<ListItemCardRadiobuttonWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for icon_button component.
  late IconButtonModel iconButtonModel;
  // Model for simple_badge_gradient component.
  late SimpleBadgeGradientModel simpleBadgeGradientModel;

  @override
  void initState(BuildContext context) {
    iconButtonModel = createModel(context, () => IconButtonModel());
    simpleBadgeGradientModel =
        createModel(context, () => SimpleBadgeGradientModel());
  }

  @override
  void dispose() {
    iconButtonModel.dispose();
    simpleBadgeGradientModel.dispose();
  }
}

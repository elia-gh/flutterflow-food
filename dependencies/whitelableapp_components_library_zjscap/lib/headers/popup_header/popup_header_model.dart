import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/buttons/button/tertiary_button/tertiary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'popup_header_widget.dart' show PopupHeaderWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PopupHeaderModel extends FlutterFlowModel<PopupHeaderWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Tertiary_button component.
  late TertiaryButtonModel tertiaryButtonModel;
  // Model for Secondary_button component.
  late SecondaryButtonModel secondaryButtonModel;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;

  @override
  void initState(BuildContext context) {
    tertiaryButtonModel = createModel(context, () => TertiaryButtonModel());
    secondaryButtonModel = createModel(context, () => SecondaryButtonModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
  }

  @override
  void dispose() {
    tertiaryButtonModel.dispose();
    secondaryButtonModel.dispose();
    primaryButtonModel.dispose();
  }
}

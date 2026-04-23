import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button_with_two_icons/primary_button_leadingicon/primary_button_leadingicon_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'protocol_support_bottomsheet_widget.dart'
    show ProtocolSupportBottomsheetWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProtocolSupportBottomsheetModel
    extends FlutterFlowModel<ProtocolSupportBottomsheetWidget> {
  ///  Local state fields for this component.

  String? selectedFilterOption;

  ///  State fields for stateful widgets in this component.

  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;
  // Model for Primary_button_leadingicon component.
  late PrimaryButtonLeadingiconModel primaryButtonLeadingiconModel;

  @override
  void initState(BuildContext context) {
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
    primaryButtonLeadingiconModel =
        createModel(context, () => PrimaryButtonLeadingiconModel());
  }

  @override
  void dispose() {
    primaryButtonModel.dispose();
    primaryButtonLeadingiconModel.dispose();
  }
}

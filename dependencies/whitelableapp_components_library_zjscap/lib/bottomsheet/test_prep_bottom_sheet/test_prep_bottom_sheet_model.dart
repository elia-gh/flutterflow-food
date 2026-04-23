import '/buttons/icon_button/icon_button_widget.dart';
import '/buttons/primary_button_gradient_tri_color/primary_button_gradient_tri_color_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:styled_divider/styled_divider.dart';
import 'test_prep_bottom_sheet_widget.dart' show TestPrepBottomSheetWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TestPrepBottomSheetModel
    extends FlutterFlowModel<TestPrepBottomSheetWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for icon_button component.
  late IconButtonModel iconButtonModel1;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel2;
  // Model for Primary_Button_Gradient_TriColor component.
  late PrimaryButtonGradientTriColorModel primaryButtonGradientTriColorModel;

  @override
  void initState(BuildContext context) {
    iconButtonModel1 = createModel(context, () => IconButtonModel());
    iconButtonModel2 = createModel(context, () => IconButtonModel());
    primaryButtonGradientTriColorModel =
        createModel(context, () => PrimaryButtonGradientTriColorModel());
  }

  @override
  void dispose() {
    iconButtonModel1.dispose();
    iconButtonModel2.dispose();
    primaryButtonGradientTriColorModel.dispose();
  }
}

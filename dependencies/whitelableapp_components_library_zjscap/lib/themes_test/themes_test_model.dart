import '/components/xx_background_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'themes_test_widget.dart' show ThemesTestWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ThemesTestModel extends FlutterFlowModel<ThemesTestWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for xxBackground component.
  late XxBackgroundModel xxBackgroundModel;

  @override
  void initState(BuildContext context) {
    xxBackgroundModel = createModel(context, () => XxBackgroundModel());
  }

  @override
  void dispose() {
    xxBackgroundModel.dispose();
  }
}

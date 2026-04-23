import '/buttons/button/primary_button/primary_button_widget.dart';
import '/filters/filter/filter_widget.dart';
import '/filters/test_result_list/test_result_list_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'filter_test_page_widget.dart' show FilterTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class FilterTestPageModel extends FlutterFlowModel<FilterTestPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;
  // Model for test_result_list component.
  late TestResultListModel testResultListModel;

  @override
  void initState(BuildContext context) {
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
    testResultListModel = createModel(context, () => TestResultListModel());
  }

  @override
  void dispose() {
    primaryButtonModel.dispose();
    testResultListModel.dispose();
  }
}

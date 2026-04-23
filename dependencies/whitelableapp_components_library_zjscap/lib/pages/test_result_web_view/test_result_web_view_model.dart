import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_web_view.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/headers/ai_header_componentv2/ai_header_componentv2_widget.dart';
import 'dart:ui';
import 'test_result_web_view_widget.dart' show TestResultWebViewWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TestResultWebViewModel extends FlutterFlowModel<TestResultWebViewWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ai_header_componentv2 component.
  late AiHeaderComponentv2Model aiHeaderComponentv2Model;

  @override
  void initState(BuildContext context) {
    aiHeaderComponentv2Model =
        createModel(context, () => AiHeaderComponentv2Model());
  }

  @override
  void dispose() {
    aiHeaderComponentv2Model.dispose();
  }
}

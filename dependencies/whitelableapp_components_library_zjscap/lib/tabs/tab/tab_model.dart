import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'tab_widget.dart' show TabWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TabModel extends FlutterFlowModel<TabWidget> {
  ///  Local state fields for this component.

  String? selectedTab;

  int tabIndex = 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

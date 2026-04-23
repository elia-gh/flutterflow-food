import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/sets/sets_widget.dart';
import 'dart:ui';
import 'subcard_xl_sets_widget.dart' show SubcardXlSetsWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SubcardXlSetsModel extends FlutterFlowModel<SubcardXlSetsWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for sets component.
  late SetsModel setsModel1;
  // Model for sets component.
  late SetsModel setsModel2;
  // Model for sets component.
  late SetsModel setsModel3;

  @override
  void initState(BuildContext context) {
    setsModel1 = createModel(context, () => SetsModel());
    setsModel2 = createModel(context, () => SetsModel());
    setsModel3 = createModel(context, () => SetsModel());
  }

  @override
  void dispose() {
    setsModel1.dispose();
    setsModel2.dispose();
    setsModel3.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/reps/reps_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'subcard_xl_reps_widget.dart' show SubcardXlRepsWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SubcardXlRepsModel extends FlutterFlowModel<SubcardXlRepsWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for reps component.
  late RepsModel repsModel;

  @override
  void initState(BuildContext context) {
    repsModel = createModel(context, () => RepsModel());
  }

  @override
  void dispose() {
    repsModel.dispose();
  }
}

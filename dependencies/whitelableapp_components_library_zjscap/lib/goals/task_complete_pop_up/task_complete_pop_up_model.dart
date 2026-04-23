import '/buttons/button_v2/button_v2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'task_complete_pop_up_widget.dart' show TaskCompletePopUpWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TaskCompletePopUpModel extends FlutterFlowModel<TaskCompletePopUpWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for button_v2 component.
  late ButtonV2Model buttonV2Model1;
  // Model for button_v2 component.
  late ButtonV2Model buttonV2Model2;

  @override
  void initState(BuildContext context) {
    buttonV2Model1 = createModel(context, () => ButtonV2Model());
    buttonV2Model2 = createModel(context, () => ButtonV2Model());
  }

  @override
  void dispose() {
    buttonV2Model1.dispose();
    buttonV2Model2.dispose();
  }
}

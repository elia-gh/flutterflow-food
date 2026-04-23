import '/buttons/add_button/add_button_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'useful_tips_card_no_action_widget.dart'
    show UsefulTipsCardNoActionWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UsefulTipsCardNoActionModel
    extends FlutterFlowModel<UsefulTipsCardNoActionWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for AddButton component.
  late AddButtonModel addButtonModel;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel;

  @override
  void initState(BuildContext context) {
    addButtonModel = createModel(context, () => AddButtonModel());
    iconButtonModel = createModel(context, () => IconButtonModel());
  }

  @override
  void dispose() {
    addButtonModel.dispose();
    iconButtonModel.dispose();
  }
}

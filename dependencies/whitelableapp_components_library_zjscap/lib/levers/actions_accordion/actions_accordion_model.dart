import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/levers/accordion_action_item/accordion_action_item_widget.dart';
import 'dart:ui';
import 'actions_accordion_widget.dart' show ActionsAccordionWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ActionsAccordionModel extends FlutterFlowModel<ActionsAccordionWidget> {
  ///  Local state fields for this component.

  bool isOpen = false;

  ///  State fields for stateful widgets in this component.

  // Models for accordion_action_item dynamic component.
  late FlutterFlowDynamicModels<AccordionActionItemModel>
      accordionActionItemModels;

  @override
  void initState(BuildContext context) {
    accordionActionItemModels =
        FlutterFlowDynamicModels(() => AccordionActionItemModel());
  }

  @override
  void dispose() {
    accordionActionItemModels.dispose();
  }
}

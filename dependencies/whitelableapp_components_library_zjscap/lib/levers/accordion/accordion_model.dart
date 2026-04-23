import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/levers/accordion_action_item/accordion_action_item_widget.dart';
import 'dart:ui';
import 'accordion_widget.dart' show AccordionWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AccordionModel extends FlutterFlowModel<AccordionWidget> {
  ///  Local state fields for this component.

  bool isOpen = false;

  ///  State fields for stateful widgets in this component.

  // Model for accordion_action_item component.
  late AccordionActionItemModel accordionActionItemModel1;
  // Model for accordion_action_item component.
  late AccordionActionItemModel accordionActionItemModel2;
  // Model for accordion_action_item component.
  late AccordionActionItemModel accordionActionItemModel3;
  // Model for accordion_action_item component.
  late AccordionActionItemModel accordionActionItemModel4;
  // Model for accordion_action_item component.
  late AccordionActionItemModel accordionActionItemModel5;

  @override
  void initState(BuildContext context) {
    accordionActionItemModel1 =
        createModel(context, () => AccordionActionItemModel());
    accordionActionItemModel2 =
        createModel(context, () => AccordionActionItemModel());
    accordionActionItemModel3 =
        createModel(context, () => AccordionActionItemModel());
    accordionActionItemModel4 =
        createModel(context, () => AccordionActionItemModel());
    accordionActionItemModel5 =
        createModel(context, () => AccordionActionItemModel());
  }

  @override
  void dispose() {
    accordionActionItemModel1.dispose();
    accordionActionItemModel2.dispose();
    accordionActionItemModel3.dispose();
    accordionActionItemModel4.dispose();
    accordionActionItemModel5.dispose();
  }
}

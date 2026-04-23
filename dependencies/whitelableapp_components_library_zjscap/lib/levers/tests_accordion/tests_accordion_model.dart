import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/levers/accordion_test_item/accordion_test_item_widget.dart';
import 'dart:ui';
import 'tests_accordion_widget.dart' show TestsAccordionWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class TestsAccordionModel extends FlutterFlowModel<TestsAccordionWidget> {
  ///  Local state fields for this component.

  bool isOpen = false;

  ///  State fields for stateful widgets in this component.

  // Models for accordion_test_item dynamic component.
  late FlutterFlowDynamicModels<AccordionTestItemModel>
      accordionTestItemModels1;
  // Models for accordion_test_item dynamic component.
  late FlutterFlowDynamicModels<AccordionTestItemModel>
      accordionTestItemModels2;

  @override
  void initState(BuildContext context) {
    accordionTestItemModels1 =
        FlutterFlowDynamicModels(() => AccordionTestItemModel());
    accordionTestItemModels2 =
        FlutterFlowDynamicModels(() => AccordionTestItemModel());
  }

  @override
  void dispose() {
    accordionTestItemModels1.dispose();
    accordionTestItemModels2.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/inputs/primary_selection_card/primary_selection_card_widget.dart';
import '/inputs/secondary_selection_card/secondary_selection_card_widget.dart';
import 'dart:ui';
import 'input_base_test_page_widget.dart' show InputBaseTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class InputBaseTestPageModel extends FlutterFlowModel<InputBaseTestPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PrimarySelectionCard component.
  late PrimarySelectionCardModel primarySelectionCardModel;
  // Model for SecondarySelectionCard component.
  late SecondarySelectionCardModel secondarySelectionCardModel1;
  // Model for SecondarySelectionCard component.
  late SecondarySelectionCardModel secondarySelectionCardModel2;

  @override
  void initState(BuildContext context) {
    primarySelectionCardModel =
        createModel(context, () => PrimarySelectionCardModel());
    secondarySelectionCardModel1 =
        createModel(context, () => SecondarySelectionCardModel());
    secondarySelectionCardModel2 =
        createModel(context, () => SecondarySelectionCardModel());
  }

  @override
  void dispose() {
    primarySelectionCardModel.dispose();
    secondarySelectionCardModel1.dispose();
    secondarySelectionCardModel2.dispose();
  }
}

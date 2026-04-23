import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/subcard/subcard_xl_reps/subcard_xl_reps_widget.dart';
import 'dart:ui';
import 'subcard_page_widget.dart' show SubcardPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SubcardPageModel extends FlutterFlowModel<SubcardPageWidget> {
  ///  Local state fields for this page.

  List<String> items = ['Item 1'];
  void addToItems(String item) => items.add(item);
  void removeFromItems(String item) => items.remove(item);
  void removeAtIndexFromItems(int index) => items.removeAt(index);
  void insertAtIndexInItems(int index, String item) =>
      items.insert(index, item);
  void updateItemsAtIndex(int index, Function(String) updateFn) =>
      items[index] = updateFn(items[index]);

  ///  State fields for stateful widgets in this page.

  // Models for subcard_xl_reps dynamic component.
  late FlutterFlowDynamicModels<SubcardXlRepsModel> subcardXlRepsModels;
  // Model for Secondary_button component.
  late SecondaryButtonModel secondaryButtonModel;

  @override
  void initState(BuildContext context) {
    subcardXlRepsModels = FlutterFlowDynamicModels(() => SubcardXlRepsModel());
    secondaryButtonModel = createModel(context, () => SecondaryButtonModel());
  }

  @override
  void dispose() {
    subcardXlRepsModels.dispose();
    secondaryButtonModel.dispose();
  }
}

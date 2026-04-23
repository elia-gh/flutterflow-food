import '/buttons/button/primary_button_copy/primary_button_copy_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/list_item_checkbox/list_item_checkbox_widget.dart';
import 'dart:ui';
import 'education_filter_widget.dart' show EducationFilterWidget;
import 'package:expandable/expandable.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EducationFilterModel extends FlutterFlowModel<EducationFilterWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Secondary_button component.
  late SecondaryButtonModel secondaryButtonModel;
  // Model for Primary_buttonCopy component.
  late PrimaryButtonCopyModel primaryButtonCopyModel;
  // Models for list_item_checkbox dynamic component.
  late FlutterFlowDynamicModels<ListItemCheckboxModel> listItemCheckboxModels;

  @override
  void initState(BuildContext context) {
    secondaryButtonModel = createModel(context, () => SecondaryButtonModel());
    primaryButtonCopyModel =
        createModel(context, () => PrimaryButtonCopyModel());
    listItemCheckboxModels =
        FlutterFlowDynamicModels(() => ListItemCheckboxModel());
  }

  @override
  void dispose() {
    secondaryButtonModel.dispose();
    primaryButtonCopyModel.dispose();
    listItemCheckboxModels.dispose();
  }
}

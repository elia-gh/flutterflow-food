import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/list_item_radiobutton/list_item_radiobutton_widget.dart';
import 'dart:ui';
import 'saved_meals_custom_filter_widget.dart'
    show SavedMealsCustomFilterWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SavedMealsCustomFilterModel
    extends FlutterFlowModel<SavedMealsCustomFilterWidget> {
  ///  Local state fields for this component.

  String? selectedFilterOption;

  ///  State fields for stateful widgets in this component.

  // Model for Secondary_button component.
  late SecondaryButtonModel secondaryButtonModel;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;
  // Models for list_item_radiobutton dynamic component.
  late FlutterFlowDynamicModels<ListItemRadiobuttonModel>
      listItemRadiobuttonModels;

  @override
  void initState(BuildContext context) {
    secondaryButtonModel = createModel(context, () => SecondaryButtonModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
    listItemRadiobuttonModels =
        FlutterFlowDynamicModels(() => ListItemRadiobuttonModel());
  }

  @override
  void dispose() {
    secondaryButtonModel.dispose();
    primaryButtonModel.dispose();
    listItemRadiobuttonModels.dispose();
  }
}

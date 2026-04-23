import '/buttons/button/primary_button_dynamic/primary_button_dynamic_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'custom_choice_chips_widget.dart' show CustomChoiceChipsWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CustomChoiceChipsModel extends FlutterFlowModel<CustomChoiceChipsWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Primary_button_dynamic component.
  late PrimaryButtonDynamicModel primaryButtonDynamicModel;

  @override
  void initState(BuildContext context) {
    primaryButtonDynamicModel =
        createModel(context, () => PrimaryButtonDynamicModel());
  }

  @override
  void dispose() {
    primaryButtonDynamicModel.dispose();
  }
}

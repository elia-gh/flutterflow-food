import '/buttons/link_button/secondary_link_button/secondary_link_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'checkbox_text_card_widget.dart' show CheckboxTextCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CheckboxTextCardModel extends FlutterFlowModel<CheckboxTextCardWidget> {
  ///  Local state fields for this component.

  bool isChecked = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Model for Secondary_link_button component.
  late SecondaryLinkButtonModel secondaryLinkButtonModel;

  @override
  void initState(BuildContext context) {
    secondaryLinkButtonModel =
        createModel(context, () => SecondaryLinkButtonModel());
  }

  @override
  void dispose() {
    secondaryLinkButtonModel.dispose();
  }
}

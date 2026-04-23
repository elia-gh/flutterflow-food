import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pop_up_dark/pop_up_button_indicator_dark/pop_up_button_indicator_dark_widget.dart';
import 'dart:ui';
import 'popup_dark_confirmation_dialog_widget.dart'
    show PopupDarkConfirmationDialogWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PopupDarkConfirmationDialogModel
    extends FlutterFlowModel<PopupDarkConfirmationDialogWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for pop_up_button_indicator_dark component.
  late PopUpButtonIndicatorDarkModel popUpButtonIndicatorDarkModel;
  // Model for Secondary_button component.
  late SecondaryButtonModel secondaryButtonModel;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;

  @override
  void initState(BuildContext context) {
    popUpButtonIndicatorDarkModel =
        createModel(context, () => PopUpButtonIndicatorDarkModel());
    secondaryButtonModel = createModel(context, () => SecondaryButtonModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
  }

  @override
  void dispose() {
    popUpButtonIndicatorDarkModel.dispose();
    secondaryButtonModel.dispose();
    primaryButtonModel.dispose();
  }
}

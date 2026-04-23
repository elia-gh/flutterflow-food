import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pop_up_dark/pop_up_button_indicator_light/pop_up_button_indicator_light_widget.dart';
import 'dart:ui';
import 'popup_light_confirmation_dialog_widget.dart'
    show PopupLightConfirmationDialogWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PopupLightConfirmationDialogModel
    extends FlutterFlowModel<PopupLightConfirmationDialogWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for pop_up_button_indicator_light component.
  late PopUpButtonIndicatorLightModel popUpButtonIndicatorLightModel;
  // Model for Secondary_button component.
  late SecondaryButtonModel secondaryButtonModel;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;

  @override
  void initState(BuildContext context) {
    popUpButtonIndicatorLightModel =
        createModel(context, () => PopUpButtonIndicatorLightModel());
    secondaryButtonModel = createModel(context, () => SecondaryButtonModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
  }

  @override
  void dispose() {
    popUpButtonIndicatorLightModel.dispose();
    secondaryButtonModel.dispose();
    primaryButtonModel.dispose();
  }
}

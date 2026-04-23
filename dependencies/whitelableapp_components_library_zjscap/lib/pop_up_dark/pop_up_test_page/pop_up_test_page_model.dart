import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pop_up_dark/pop_up_white_countdown_timer/pop_up_white_countdown_timer_widget.dart';
import '/pop_up_dark/popup_dark_confirmation_dialog/popup_dark_confirmation_dialog_widget.dart';
import '/pop_up_dark/popup_dark_countdown_timer/popup_dark_countdown_timer_widget.dart';
import '/pop_up_dark/popup_light_confirmation_dialog/popup_light_confirmation_dialog_widget.dart';
import 'dart:ui';
import 'pop_up_test_page_widget.dart' show PopUpTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class PopUpTestPageModel extends FlutterFlowModel<PopUpTestPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PopupDarkCountdownTimer component.
  late PopupDarkCountdownTimerModel popupDarkCountdownTimerModel;
  // Model for PopUpWhiteCountdownTimer component.
  late PopUpWhiteCountdownTimerModel popUpWhiteCountdownTimerModel;
  // Model for PopupDarkConfirmationDialog component.
  late PopupDarkConfirmationDialogModel popupDarkConfirmationDialogModel;
  // Model for PopupLightConfirmationDialog component.
  late PopupLightConfirmationDialogModel popupLightConfirmationDialogModel;

  @override
  void initState(BuildContext context) {
    popupDarkCountdownTimerModel =
        createModel(context, () => PopupDarkCountdownTimerModel());
    popUpWhiteCountdownTimerModel =
        createModel(context, () => PopUpWhiteCountdownTimerModel());
    popupDarkConfirmationDialogModel =
        createModel(context, () => PopupDarkConfirmationDialogModel());
    popupLightConfirmationDialogModel =
        createModel(context, () => PopupLightConfirmationDialogModel());
  }

  @override
  void dispose() {
    popupDarkCountdownTimerModel.dispose();
    popUpWhiteCountdownTimerModel.dispose();
    popupDarkConfirmationDialogModel.dispose();
    popupLightConfirmationDialogModel.dispose();
  }
}

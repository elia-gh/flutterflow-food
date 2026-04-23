import '/bottomsheet/food_daily_schedule_bottomsheet/food_daily_schedule_bottomsheet_widget.dart';
import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/buttons/switch/custom_switch/custom_switch_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'food_preferences_bottomsheet_widget.dart'
    show FoodPreferencesBottomsheetWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class FoodPreferencesBottomsheetModel
    extends FlutterFlowModel<FoodPreferencesBottomsheetWidget> {
  ///  Local state fields for this component.

  String? selectedFilterOption;

  ///  State fields for stateful widgets in this component.

  // Model for Secondary_button component.
  late SecondaryButtonModel secondaryButtonModel;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;
  // Model for Primary_link_button_dynamic component.
  late PrimaryLinkButtonDynamicModel primaryLinkButtonDynamicModel;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel1;
  // Model for Custom_switch component.
  late CustomSwitchModel customSwitchModel1;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel2;
  // Model for Custom_switch component.
  late CustomSwitchModel customSwitchModel2;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel3;
  // Model for Custom_switch component.
  late CustomSwitchModel customSwitchModel3;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel4;
  // Model for Custom_switch component.
  late CustomSwitchModel customSwitchModel4;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel5;
  // Model for Custom_switch component.
  late CustomSwitchModel customSwitchModel5;

  @override
  void initState(BuildContext context) {
    secondaryButtonModel = createModel(context, () => SecondaryButtonModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
    primaryLinkButtonDynamicModel =
        createModel(context, () => PrimaryLinkButtonDynamicModel());
    iconButtonModel1 = createModel(context, () => IconButtonModel());
    customSwitchModel1 = createModel(context, () => CustomSwitchModel());
    iconButtonModel2 = createModel(context, () => IconButtonModel());
    customSwitchModel2 = createModel(context, () => CustomSwitchModel());
    iconButtonModel3 = createModel(context, () => IconButtonModel());
    customSwitchModel3 = createModel(context, () => CustomSwitchModel());
    iconButtonModel4 = createModel(context, () => IconButtonModel());
    customSwitchModel4 = createModel(context, () => CustomSwitchModel());
    iconButtonModel5 = createModel(context, () => IconButtonModel());
    customSwitchModel5 = createModel(context, () => CustomSwitchModel());
  }

  @override
  void dispose() {
    secondaryButtonModel.dispose();
    primaryButtonModel.dispose();
    primaryLinkButtonDynamicModel.dispose();
    iconButtonModel1.dispose();
    customSwitchModel1.dispose();
    iconButtonModel2.dispose();
    customSwitchModel2.dispose();
    iconButtonModel3.dispose();
    customSwitchModel3.dispose();
    iconButtonModel4.dispose();
    customSwitchModel4.dispose();
    iconButtonModel5.dispose();
    customSwitchModel5.dispose();
  }
}

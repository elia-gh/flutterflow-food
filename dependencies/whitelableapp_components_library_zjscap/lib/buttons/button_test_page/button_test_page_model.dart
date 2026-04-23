import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/buttons/button/tertiary_button/tertiary_button_widget.dart';
import '/buttons/button_round/primary_button_round/primary_button_round_widget.dart';
import '/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart';
import '/buttons/button_round/tertiary_button_round/tertiary_button_round_widget.dart';
import '/buttons/button_with_two_icons/primary_button_two_icons/primary_button_two_icons_widget.dart';
import '/buttons/button_with_two_icons/secondary_button_two_icons/secondary_button_two_icons_widget.dart';
import '/buttons/button_with_two_icons/tertiary_button_two_icons/tertiary_button_two_icons_widget.dart';
import '/buttons/checkbox/custom_check_box/custom_check_box_widget.dart';
import '/buttons/link_button/primary_link_button/primary_link_button_widget.dart';
import '/buttons/link_button/secondary_link_button/secondary_link_button_widget.dart';
import '/buttons/link_button/tertiary_link_button/tertiary_link_button_widget.dart';
import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/buttons/link_button_with_icon/secondary_link_button_dynamic/secondary_link_button_dynamic_widget.dart';
import '/buttons/link_button_with_icon/tertiary_link_button_with_icon/tertiary_link_button_with_icon_widget.dart';
import '/buttons/radio_button/vertical_custom_radio/vertical_custom_radio_widget.dart';
import '/buttons/switch/custom_switch/custom_switch_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'button_test_page_widget.dart' show ButtonTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class ButtonTestPageModel extends FlutterFlowModel<ButtonTestPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;
  // Model for Secondary_button component.
  late SecondaryButtonModel secondaryButtonModel;
  // Model for Tertiary_button component.
  late TertiaryButtonModel tertiaryButtonModel;
  // Model for Primary_button_two_icons component.
  late PrimaryButtonTwoIconsModel primaryButtonTwoIconsModel;
  // Model for Secondary_button_two_icons component.
  late SecondaryButtonTwoIconsModel secondaryButtonTwoIconsModel;
  // Model for Tertiary_button_two_icons component.
  late TertiaryButtonTwoIconsModel tertiaryButtonTwoIconsModel;
  // Model for Primary_button_round component.
  late PrimaryButtonRoundModel primaryButtonRoundModel;
  // Model for Secondary_button_round component.
  late SecondaryButtonRoundModel secondaryButtonRoundModel;
  // Model for TertiaryButtonRound.
  late TertiaryButtonRoundModel tertiaryButtonRoundModel;
  // Model for Secondary_link_button component.
  late SecondaryLinkButtonModel secondaryLinkButtonModel;
  // Model for Tertiary_link_button component.
  late TertiaryLinkButtonModel tertiaryLinkButtonModel;
  // Model for Primary_link_button component.
  late PrimaryLinkButtonModel primaryLinkButtonModel;
  // Model for Primary_link_button_dynamic component.
  late PrimaryLinkButtonDynamicModel primaryLinkButtonDynamicModel;
  // Model for Secondary_link_button_dynamic component.
  late SecondaryLinkButtonDynamicModel secondaryLinkButtonDynamicModel;
  // Model for Tertiary_link_button_with_icon component.
  late TertiaryLinkButtonWithIconModel tertiaryLinkButtonWithIconModel;
  // Model for Custom_switch component.
  late CustomSwitchModel customSwitchModel;
  // Model for Custom_check_box component.
  late CustomCheckBoxModel customCheckBoxModel;
  // Model for Vertical_custom_radio component.
  late VerticalCustomRadioModel verticalCustomRadioModel;

  @override
  void initState(BuildContext context) {
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
    secondaryButtonModel = createModel(context, () => SecondaryButtonModel());
    tertiaryButtonModel = createModel(context, () => TertiaryButtonModel());
    primaryButtonTwoIconsModel =
        createModel(context, () => PrimaryButtonTwoIconsModel());
    secondaryButtonTwoIconsModel =
        createModel(context, () => SecondaryButtonTwoIconsModel());
    tertiaryButtonTwoIconsModel =
        createModel(context, () => TertiaryButtonTwoIconsModel());
    primaryButtonRoundModel =
        createModel(context, () => PrimaryButtonRoundModel());
    secondaryButtonRoundModel =
        createModel(context, () => SecondaryButtonRoundModel());
    tertiaryButtonRoundModel =
        createModel(context, () => TertiaryButtonRoundModel());
    secondaryLinkButtonModel =
        createModel(context, () => SecondaryLinkButtonModel());
    tertiaryLinkButtonModel =
        createModel(context, () => TertiaryLinkButtonModel());
    primaryLinkButtonModel =
        createModel(context, () => PrimaryLinkButtonModel());
    primaryLinkButtonDynamicModel =
        createModel(context, () => PrimaryLinkButtonDynamicModel());
    secondaryLinkButtonDynamicModel =
        createModel(context, () => SecondaryLinkButtonDynamicModel());
    tertiaryLinkButtonWithIconModel =
        createModel(context, () => TertiaryLinkButtonWithIconModel());
    customSwitchModel = createModel(context, () => CustomSwitchModel());
    customCheckBoxModel = createModel(context, () => CustomCheckBoxModel());
    verticalCustomRadioModel =
        createModel(context, () => VerticalCustomRadioModel());
  }

  @override
  void dispose() {
    primaryButtonModel.dispose();
    secondaryButtonModel.dispose();
    tertiaryButtonModel.dispose();
    primaryButtonTwoIconsModel.dispose();
    secondaryButtonTwoIconsModel.dispose();
    tertiaryButtonTwoIconsModel.dispose();
    primaryButtonRoundModel.dispose();
    secondaryButtonRoundModel.dispose();
    tertiaryButtonRoundModel.dispose();
    secondaryLinkButtonModel.dispose();
    tertiaryLinkButtonModel.dispose();
    primaryLinkButtonModel.dispose();
    primaryLinkButtonDynamicModel.dispose();
    secondaryLinkButtonDynamicModel.dispose();
    tertiaryLinkButtonWithIconModel.dispose();
    customSwitchModel.dispose();
    customCheckBoxModel.dispose();
    verticalCustomRadioModel.dispose();
  }
}

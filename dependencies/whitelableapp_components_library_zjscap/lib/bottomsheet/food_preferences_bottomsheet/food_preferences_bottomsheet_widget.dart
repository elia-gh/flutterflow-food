import '/bottomsheet/food_daily_schedule_bottomsheet/food_daily_schedule_bottomsheet_widget.dart';
import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/buttons/switch/custom_switch/custom_switch_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'food_preferences_bottomsheet_model.dart';
export 'food_preferences_bottomsheet_model.dart';

class FoodPreferencesBottomsheetWidget extends StatefulWidget {
  const FoodPreferencesBottomsheetWidget({
    super.key,
    this.primaryButtonName,
    this.primaryButtonIsDisabled,
    required this.primaryButtonAction,
    this.showPrimaryButton,
    this.secondaryButtonName,
    this.secondaryButtonIsDisabled,
    required this.secondaryButtonAction,
    this.buttonsWidth,
    this.buttonsHeight,
    this.buttonsFontSize,
    bool? showSecondaryButton,
    this.description,
    String? label,
    this.categoryLabel1,
    this.categoryLabel2,
    required this.dailyScheduleList,
  })  : this.showSecondaryButton = showSecondaryButton ?? false,
        this.label = label ?? 'labeltext';

  final String? primaryButtonName;
  final bool? primaryButtonIsDisabled;
  final Future Function()? primaryButtonAction;
  final bool? showPrimaryButton;
  final String? secondaryButtonName;
  final bool? secondaryButtonIsDisabled;
  final Future Function()? secondaryButtonAction;
  final double? buttonsWidth;
  final double? buttonsHeight;
  final int? buttonsFontSize;
  final bool showSecondaryButton;

  /// Description
  final String? description;

  final String label;

  /// FOOD DIARY VIEW
  final String? categoryLabel1;

  /// ADDITIONAL OPTIONS
  final String? categoryLabel2;

  final List<dynamic>? dailyScheduleList;

  @override
  State<FoodPreferencesBottomsheetWidget> createState() =>
      _FoodPreferencesBottomsheetWidgetState();
}

class _FoodPreferencesBottomsheetWidgetState
    extends State<FoodPreferencesBottomsheetWidget> {
  late FoodPreferencesBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodPreferencesBottomsheetModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 64.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).bGPopupGradientTop,
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 600.0,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 16.0,
                color: FlutterFlowTheme.of(context).dropShadowM,
                offset: Offset(
                  4.0,
                  4.0,
                ),
              )
            ],
            gradient: LinearGradient(
              colors: [
                FlutterFlowTheme.of(context).bGPopupGradientTop,
                FlutterFlowTheme.of(context).bGPopupGradientBottom
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(0.0, -1.0),
              end: AlignmentDirectional(0, 1.0),
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget!.label,
                            'Preferences',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: FlutterFlowTheme.of(context).textPrimary,
                                fontSize: 20.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            if (widget!.showSecondaryButton)
                              wrapWithModel(
                                model: _model.secondaryButtonModel,
                                updateCallback: () => safeSetState(() {}),
                                child: SecondaryButtonWidget(
                                  buttonName: widget!.secondaryButtonName,
                                  isDisabled: widget!.secondaryButtonIsDisabled,
                                  buttonFontSize: valueOrDefault<double>(
                                    widget!.buttonsFontSize?.toDouble(),
                                    14.0,
                                  ),
                                  buttonWidth: widget!.buttonsWidth,
                                  buttonHeight: widget!.buttonsHeight,
                                  hasIcon: false,
                                  buttonColor: FlutterFlowTheme.of(context)
                                      .buttonSecondaryDefault,
                                  borderColor: FlutterFlowTheme.of(context)
                                      .strokeButtonSecondary,
                                  onTap: () async {
                                    await widget.secondaryButtonAction?.call();
                                  },
                                ),
                              ),
                            wrapWithModel(
                              model: _model.primaryButtonModel,
                              updateCallback: () => safeSetState(() {}),
                              child: PrimaryButtonWidget(
                                buttonWidth: widget!.buttonsWidth,
                                buttonHeight: widget!.buttonsHeight,
                                buttonName: valueOrDefault<String>(
                                  widget!.primaryButtonName,
                                  'Update',
                                ),
                                isDisabled: widget!.primaryButtonIsDisabled,
                                buttonFontSize: valueOrDefault<double>(
                                  widget!.buttonsFontSize?.toDouble(),
                                  14.0,
                                ),
                                borderColor: FlutterFlowTheme.of(context)
                                    .strokeButtonSecondary,
                                buttonGradientColor1:
                                    FlutterFlowTheme.of(context)
                                        .buttonPrimaryDefault2,
                                buttonGradientColor2:
                                    FlutterFlowTheme.of(context)
                                        .buttonPrimaryDefault,
                                textColor:
                                    FlutterFlowTheme.of(context).textWhite,
                                onTap: () async {
                                  await widget.primaryButtonAction?.call();
                                },
                              ),
                            ),
                          ].divide(SizedBox(width: 4.0)),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget!.description,
                            'Add/Remove meals from your meal plan.',
                          ),
                          textAlign: TextAlign.start,
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ],
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
                Container(
                  width: double.infinity,
                  height: 436.6,
                  decoration: BoxDecoration(),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  valueOrDefault<String>(
                                    widget!.categoryLabel1,
                                    'FOOD DIARY VIEW',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                                wrapWithModel(
                                  model: _model.primaryLinkButtonDynamicModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: PrimaryLinkButtonDynamicWidget(
                                    buttonName: 'Food Schedule',
                                    isDisabled: false,
                                    buttonFontSize: 16,
                                    buttonIcon: Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .buttonPrimary1,
                                      size: 16.0,
                                    ),
                                    isDisabledIcon: false,
                                    onTap: () async {
                                      await showModalBottomSheet(
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        enableDrag: false,
                                        context: context,
                                        builder: (context) {
                                          return WebViewAware(
                                            child: Padding(
                                              padding: MediaQuery.viewInsetsOf(
                                                  context),
                                              child: Container(
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.7,
                                                child:
                                                    FoodDailyScheduleBottomsheetWidget(
                                                  dailyScheduleList: widget!
                                                      .dailyScheduleList!,
                                                  description:
                                                      'It is important to know that when it comes to eating, the timing of your meals is key. Below are your optimal daily food rhythms based on your unique biology.',
                                                  label: 'Food Daily Schedule',
                                                  cardLabelFontColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .textPrimary,
                                                  subcardLabelFontColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .textSecondary,
                                                  labelFontSize: 20.0,
                                                  sublabelFontSize: 14.0,
                                                  borderRadius: 16.0,
                                                  bgBorderColor:
                                                      Color(0x00000000),
                                                  bgGradientColor1:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bGPopupGradientTop,
                                                  bgGradientColor2:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bGPopupGradientBottom,
                                                  cardBgColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bGCardPrimary1,
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        wrapWithModel(
                                          model: _model.iconButtonModel1,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: IconButtonWidget(
                                            buttonDiameter: 40.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .strokeButtonSecondary,
                                            innerPadding: 4.0,
                                            isGradient: false,
                                            buttonIcon: Icon(
                                              Icons.sunny,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .iconSecondary,
                                              size: 16.0,
                                            ),
                                            gradientColor1:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientTop,
                                            gradientColor2:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientBottom,
                                            isDisabled: false,
                                            buttonGradientColorLeft:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientTop,
                                            buttonGradientColorRight:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientBottom,
                                            borderWidth: 1.0,
                                            onTapAction: () async {},
                                          ),
                                        ),
                                        Text(
                                          'Lunch',
                                          style: FlutterFlowTheme.of(context)
                                              .headlineMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                package:
                                                    'whitelableapp_components_library_zjscap',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .textPrimary,
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                    wrapWithModel(
                                      model: _model.customSwitchModel1,
                                      updateCallback: () => safeSetState(() {}),
                                      child: CustomSwitchWidget(
                                        isDisabled: false,
                                        onToggledOn: () async {},
                                        onToggledOff: () async {},
                                      ),
                                    ),
                                  ],
                                ),
                                Divider(
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeSecondary,
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        wrapWithModel(
                                          model: _model.iconButtonModel2,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: IconButtonWidget(
                                            buttonDiameter: 40.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .strokeButtonSecondary,
                                            innerPadding: 4.0,
                                            isGradient: false,
                                            buttonIcon: Icon(
                                              Icons.mode_night_outlined,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .iconSecondary,
                                              size: 16.0,
                                            ),
                                            gradientColor1:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientTop,
                                            gradientColor2:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientBottom,
                                            isDisabled: false,
                                            borderWidth: 1.0,
                                            onTapAction: () async {},
                                          ),
                                        ),
                                        Text(
                                          'Dinner',
                                          style: FlutterFlowTheme.of(context)
                                              .headlineMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                package:
                                                    'whitelableapp_components_library_zjscap',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .textPrimary,
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                    wrapWithModel(
                                      model: _model.customSwitchModel2,
                                      updateCallback: () => safeSetState(() {}),
                                      child: CustomSwitchWidget(
                                        isDisabled: false,
                                        onToggledOn: () async {},
                                        onToggledOff: () async {},
                                      ),
                                    ),
                                  ],
                                ),
                                Divider(
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeSecondary,
                                ),
                              ],
                            ),
                          ].divide(SizedBox(height: 8.0)),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  valueOrDefault<String>(
                                    widget!.categoryLabel2,
                                    'ADDITIONAL OPTIONS',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        wrapWithModel(
                                          model: _model.iconButtonModel3,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: IconButtonWidget(
                                            buttonDiameter: 40.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .strokeButtonSecondary,
                                            innerPadding: 4.0,
                                            isGradient: false,
                                            buttonIcon: Icon(
                                              Icons.sunny_snowing,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .iconSecondary,
                                              size: 16.0,
                                            ),
                                            gradientColor1:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientTop,
                                            gradientColor2:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientBottom,
                                            isDisabled: false,
                                            onTapAction: () async {},
                                          ),
                                        ),
                                        Text(
                                          'Breakfast',
                                          style: FlutterFlowTheme.of(context)
                                              .headlineMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                package:
                                                    'whitelableapp_components_library_zjscap',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .textPrimary,
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                    wrapWithModel(
                                      model: _model.customSwitchModel3,
                                      updateCallback: () => safeSetState(() {}),
                                      child: CustomSwitchWidget(
                                        isDisabled: false,
                                        onToggledOn: () async {},
                                        onToggledOff: () async {},
                                      ),
                                    ),
                                  ],
                                ),
                                Divider(
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeSecondary,
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        wrapWithModel(
                                          model: _model.iconButtonModel4,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: IconButtonWidget(
                                            buttonDiameter: 40.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .strokeButtonSecondary,
                                            innerPadding: 4.0,
                                            isGradient: false,
                                            buttonIcon: Icon(
                                              Icons.cookie_outlined,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .iconSecondary,
                                              size: 16.0,
                                            ),
                                            gradientColor1:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientTop,
                                            gradientColor2:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientBottom,
                                            isDisabled: false,
                                            onTapAction: () async {},
                                          ),
                                        ),
                                        Text(
                                          'Morning Snack',
                                          style: FlutterFlowTheme.of(context)
                                              .headlineMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                package:
                                                    'whitelableapp_components_library_zjscap',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .textPrimary,
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                    wrapWithModel(
                                      model: _model.customSwitchModel4,
                                      updateCallback: () => safeSetState(() {}),
                                      child: CustomSwitchWidget(
                                        isDisabled: false,
                                        onToggledOn: () async {},
                                        onToggledOff: () async {},
                                      ),
                                    ),
                                  ],
                                ),
                                Divider(
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeSecondary,
                                ),
                              ],
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        wrapWithModel(
                                          model: _model.iconButtonModel5,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: IconButtonWidget(
                                            buttonDiameter: 40.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .strokeTertiary,
                                            innerPadding: 4.0,
                                            isGradient: false,
                                            buttonIcon: Icon(
                                              Icons.cookie_outlined,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .iconSecondary,
                                              size: 16.0,
                                            ),
                                            gradientColor1:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientTop,
                                            gradientColor2:
                                                FlutterFlowTheme.of(context)
                                                    .bGPopupGradientBottom,
                                            isDisabled: false,
                                            onTapAction: () async {},
                                          ),
                                        ),
                                        Text(
                                          'Afternoon Snack',
                                          style: FlutterFlowTheme.of(context)
                                              .headlineMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                package:
                                                    'whitelableapp_components_library_zjscap',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .textPrimary,
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                    wrapWithModel(
                                      model: _model.customSwitchModel5,
                                      updateCallback: () => safeSetState(() {}),
                                      child: CustomSwitchWidget(
                                        isDisabled: false,
                                        onToggledOn: () async {},
                                        onToggledOff: () async {},
                                      ),
                                    ),
                                  ],
                                ),
                                Divider(
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeSecondary,
                                ),
                              ],
                            ),
                          ].divide(SizedBox(height: 10.0)),
                        ),
                      ),
                    ].divide(SizedBox(height: 24.0)),
                  ),
                ),
              ].divide(SizedBox(height: 32.0)),
            ),
          ),
        ),
      ],
    );
  }
}

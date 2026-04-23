import '/buttons/button_round/primary_button_round/primary_button_round_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/components/a_i_bubble_lottie_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'a_i_general_header_model.dart';
export 'a_i_general_header_model.dart';

class AIGeneralHeaderWidget extends StatefulWidget {
  const AIGeneralHeaderWidget({
    super.key,
    bool? isAiHeader,
    bool? showLeftButton,
    bool? showCenterButton,
    bool? showRightButton,
    bool? showBlueButton,
    this.headerText,
    this.gradientHeaderText,
    this.subtext,
    this.headerTextFontColor,
    this.subtextFontColor,
    this.buttonsDiameter,
    this.buttonsBorderColor,
    this.leftButtonIcon,
    this.centerButtonIcon,
    this.rightButtonIcon,
    this.leftButtonAction,
    this.centerButtonAction,
    this.rightButtonAction,
    this.blueButtonAction,
    this.blueButtonIcon,
    bool? isLeftButtonDisabled,
    bool? isCenterButtonDisabled,
    bool? isRightButtonDisabled,
    bool? isBlueButtonDisabled,
    this.headerTextFontSize,
    this.gradientHeaderTextFontSize,
    this.subtextFontSize,
    this.aiBubbleSize,
    bool? isAiBubbleWoman,
    bool? isAutoAnimateAiBubble,
    bool? showListViewToggleBtn,
    bool? isListView,
    this.gridListViewToggleAction,
    this.gridViewBtnIcon,
    this.listViewBtnIcon,
    this.blueButtonBorderColor,
  })  : this.isAiHeader = isAiHeader ?? false,
        this.showLeftButton = showLeftButton ?? false,
        this.showCenterButton = showCenterButton ?? false,
        this.showRightButton = showRightButton ?? false,
        this.showBlueButton = showBlueButton ?? false,
        this.isLeftButtonDisabled = isLeftButtonDisabled ?? false,
        this.isCenterButtonDisabled = isCenterButtonDisabled ?? false,
        this.isRightButtonDisabled = isRightButtonDisabled ?? false,
        this.isBlueButtonDisabled = isBlueButtonDisabled ?? false,
        this.isAiBubbleWoman = isAiBubbleWoman ?? false,
        this.isAutoAnimateAiBubble = isAutoAnimateAiBubble ?? false,
        this.showListViewToggleBtn = showListViewToggleBtn ?? false,
        this.isListView = isListView ?? false;

  final bool isAiHeader;
  final bool showLeftButton;
  final bool showCenterButton;
  final bool showRightButton;
  final bool showBlueButton;
  final String? headerText;
  final String? gradientHeaderText;
  final String? subtext;
  final Color? headerTextFontColor;
  final Color? subtextFontColor;
  final double? buttonsDiameter;
  final Color? buttonsBorderColor;
  final Widget? leftButtonIcon;
  final Widget? centerButtonIcon;
  final Widget? rightButtonIcon;
  final Future Function()? leftButtonAction;
  final Future Function()? centerButtonAction;
  final Future Function()? rightButtonAction;
  final Future Function()? blueButtonAction;
  final Widget? blueButtonIcon;
  final bool isLeftButtonDisabled;
  final bool isCenterButtonDisabled;
  final bool isRightButtonDisabled;
  final bool isBlueButtonDisabled;
  final double? headerTextFontSize;
  final double? gradientHeaderTextFontSize;
  final double? subtextFontSize;
  final double? aiBubbleSize;
  final bool isAiBubbleWoman;
  final bool isAutoAnimateAiBubble;
  final bool showListViewToggleBtn;
  final bool isListView;
  final Future Function()? gridListViewToggleAction;
  final Widget? gridViewBtnIcon;
  final Widget? listViewBtnIcon;
  final Color? blueButtonBorderColor;

  @override
  State<AIGeneralHeaderWidget> createState() => _AIGeneralHeaderWidgetState();
}

class _AIGeneralHeaderWidgetState extends State<AIGeneralHeaderWidget> {
  late AIGeneralHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AIGeneralHeaderModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget!.showLeftButton)
            wrapWithModel(
              model: _model.leftButtonModel,
              updateCallback: () => safeSetState(() {}),
              child: IconButtonWidget(
                buttonDiameter: valueOrDefault<double>(
                  widget!.buttonsDiameter,
                  44.0,
                ),
                borderColor: valueOrDefault<Color>(
                  widget!.buttonsBorderColor,
                  FlutterFlowTheme.of(context).strokeButtonSecondary,
                ),
                innerPadding: 5.0,
                buttonColor:
                    FlutterFlowTheme.of(context).buttonSecondaryDefault,
                isGradient: false,
                buttonIcon: widget!.leftButtonIcon,
                isDisabled: widget!.isLeftButtonDisabled,
                onTapAction: () async {
                  await widget.leftButtonAction?.call();
                },
              ),
            ),
          Expanded(
            child: Builder(
              builder: (context) {
                if (widget!.isAiHeader) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44.0,
                          height: 44.0,
                          decoration: BoxDecoration(),
                          child: wrapWithModel(
                            model: _model.aIBubbleLottieModel,
                            updateCallback: () => safeSetState(() {}),
                            child: AIBubbleLottieWidget(
                              lottieHeight: valueOrDefault<double>(
                                widget!.aiBubbleSize,
                                44.0,
                              ),
                              lottieWidth: valueOrDefault<double>(
                                widget!.aiBubbleSize,
                                44.0,
                              ),
                              isAutoAnimate: widget!.isAutoAnimateAiBubble,
                              isAiBubbleWoman: widget!.isAiBubbleWoman,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${valueOrDefault<String>(
                                      widget!.headerText,
                                      'header',
                                    )} ',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          color: widget!.headerTextFontColor,
                                          fontSize: widget!.headerTextFontSize,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                  GradientText(
                                    valueOrDefault<String>(
                                      widget!.gradientHeaderText,
                                      'header2',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          fontSize: widget!
                                              .gradientHeaderTextFontSize,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                        ),
                                    colors: [
                                      Color(0xFFAF4DBC),
                                      Color(0xFFFFBC48)
                                    ],
                                    gradientDirection: GradientDirection.ltr,
                                    gradientType: GradientType.linear,
                                  ),
                                ],
                              ),
                              Text(
                                valueOrDefault<String>(
                                  widget!.subtext,
                                  'subtext',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: widget!.subtextFontColor,
                                      fontSize: widget!.subtextFontSize,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ),
                      ].divide(SizedBox(width: 4.0)),
                    ),
                  );
                } else {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                valueOrDefault<String>(
                                  widget!.headerText,
                                  'header',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: widget!.headerTextFontColor,
                                      fontSize: widget!.headerTextFontSize,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                              Text(
                                valueOrDefault<String>(
                                  widget!.subtext,
                                  'subtext',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: widget!.subtextFontColor,
                                      fontSize: widget!.subtextFontSize,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ),
                      ].divide(SizedBox(width: 4.0)),
                    ),
                  );
                }
              },
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              if (widget!.showCenterButton)
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                  child: wrapWithModel(
                    model: _model.centerButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: IconButtonWidget(
                      buttonDiameter: valueOrDefault<double>(
                        widget!.buttonsDiameter,
                        44.0,
                      ),
                      borderColor: valueOrDefault<Color>(
                        widget!.buttonsBorderColor,
                        FlutterFlowTheme.of(context).strokeButtonSecondary,
                      ),
                      innerPadding: 5.0,
                      buttonColor:
                          FlutterFlowTheme.of(context).buttonSecondaryDefault,
                      isGradient: false,
                      buttonIcon: widget!.centerButtonIcon,
                      isDisabled: widget!.isCenterButtonDisabled,
                      onTapAction: () async {
                        await widget.centerButtonAction?.call();
                      },
                    ),
                  ),
                ),
              if (widget!.showRightButton)
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                  child: wrapWithModel(
                    model: _model.rightButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: IconButtonWidget(
                      buttonDiameter: valueOrDefault<double>(
                        widget!.buttonsDiameter,
                        44.0,
                      ),
                      borderColor: valueOrDefault<Color>(
                        widget!.buttonsBorderColor,
                        FlutterFlowTheme.of(context).strokeButtonSecondary,
                      ),
                      innerPadding: 5.0,
                      buttonColor:
                          FlutterFlowTheme.of(context).buttonSecondaryDefault,
                      isGradient: false,
                      buttonIcon: widget!.rightButtonIcon,
                      isDisabled: widget!.isRightButtonDisabled,
                      onTapAction: () async {
                        await widget.rightButtonAction?.call();
                      },
                    ),
                  ),
                ),
              if (widget!.showListViewToggleBtn == true)
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      if (widget!.isListView == false) {
                        return wrapWithModel(
                          model: _model.gridViewButtonModel,
                          updateCallback: () => safeSetState(() {}),
                          child: IconButtonWidget(
                            buttonDiameter: widget!.buttonsDiameter,
                            borderColor: valueOrDefault<Color>(
                              widget!.buttonsBorderColor,
                              FlutterFlowTheme.of(context).strokeSecondary,
                            ),
                            innerPadding: 5.0,
                            buttonColor:
                                FlutterFlowTheme.of(context).buttonSecondary,
                            isGradient: false,
                            buttonIcon: widget!.gridViewBtnIcon,
                            isDisabled: false,
                            onTapAction: () async {
                              await widget.gridListViewToggleAction?.call();
                            },
                          ),
                        );
                      } else {
                        return wrapWithModel(
                          model: _model.listViewButtonModel,
                          updateCallback: () => safeSetState(() {}),
                          child: IconButtonWidget(
                            buttonDiameter: widget!.buttonsDiameter,
                            borderColor: valueOrDefault<Color>(
                              widget!.buttonsBorderColor,
                              FlutterFlowTheme.of(context).strokeSecondary,
                            ),
                            innerPadding: 5.0,
                            buttonColor:
                                FlutterFlowTheme.of(context).buttonSecondary,
                            isGradient: false,
                            buttonIcon: widget!.listViewBtnIcon,
                            isDisabled: false,
                            onTapAction: () async {
                              await widget.gridListViewToggleAction?.call();
                            },
                          ),
                        );
                      }
                    },
                  ),
                ),
              if (widget!.showBlueButton)
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                  child: wrapWithModel(
                    model: _model.blueButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: PrimaryButtonRoundWidget(
                      buttonDiameter: valueOrDefault<double>(
                        widget!.buttonsDiameter,
                        44.0,
                      ),
                      isDisabled: widget!.isBlueButtonDisabled,
                      buttonBorderColor: valueOrDefault<Color>(
                        widget!.blueButtonBorderColor,
                        FlutterFlowTheme.of(context).buttonPrimary1,
                      ),
                      icon: widget!.blueButtonIcon,
                      onTap: () async {
                        await widget.blueButtonAction?.call();
                      },
                    ),
                  ),
                ),
            ],
          ),
        ].divide(SizedBox(width: 4.0)),
      ),
    );
  }
}

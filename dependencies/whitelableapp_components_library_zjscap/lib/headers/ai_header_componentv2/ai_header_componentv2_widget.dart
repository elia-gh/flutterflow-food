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
import 'ai_header_componentv2_model.dart';
export 'ai_header_componentv2_model.dart';

class AiHeaderComponentv2Widget extends StatefulWidget {
  const AiHeaderComponentv2Widget({
    super.key,
    this.lottieurl,
    bool? isListView,
    bool? isRegularHeader,
    this.header,
    this.subText,
    this.headerAI,
    this.headerAIGradient,
    bool? showGridListButton,
    this.btnDiameter,
    this.btnBorderColor,
    this.btnInnerPadding,
    this.btnColor,
    this.leftButtonnIcon,
    this.centerButtonIcon,
    this.rightButtonIcon,
    this.gridButtonIcon,
    this.listButtonIcon,
    this.playButtonIcon,
    this.leftButtonAction,
    this.centerButtonAction,
    this.rightButtonAction,
    this.gridListButtonAction,
    this.playButtonAction,
    bool? isAiBubbleWoman,
  })  : this.isListView = isListView ?? false,
        this.isRegularHeader = isRegularHeader ?? false,
        this.showGridListButton = showGridListButton ?? false,
        this.isAiBubbleWoman = isAiBubbleWoman ?? false;

  final String? lottieurl;
  final bool isListView;
  final bool isRegularHeader;
  final String? header;
  final String? subText;
  final String? headerAI;
  final String? headerAIGradient;
  final bool showGridListButton;
  final double? btnDiameter;
  final Color? btnBorderColor;
  final double? btnInnerPadding;
  final Color? btnColor;
  final Widget? leftButtonnIcon;
  final Widget? centerButtonIcon;
  final Widget? rightButtonIcon;
  final Widget? gridButtonIcon;
  final Widget? listButtonIcon;
  final Widget? playButtonIcon;
  final Future Function()? leftButtonAction;
  final Future Function()? centerButtonAction;
  final Future Function()? rightButtonAction;
  final Future Function()? gridListButtonAction;
  final Future Function()? playButtonAction;
  final bool isAiBubbleWoman;

  @override
  State<AiHeaderComponentv2Widget> createState() =>
      _AiHeaderComponentv2WidgetState();
}

class _AiHeaderComponentv2WidgetState extends State<AiHeaderComponentv2Widget> {
  late AiHeaderComponentv2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AiHeaderComponentv2Model());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget!.leftButtonnIcon != null)
          wrapWithModel(
            model: _model.leftButtonModel,
            updateCallback: () => safeSetState(() {}),
            child: IconButtonWidget(
              buttonDiameter: valueOrDefault<double>(
                widget!.btnDiameter,
                44.0,
              ),
              borderColor: valueOrDefault<Color>(
                widget!.btnBorderColor,
                FlutterFlowTheme.of(context).gray400,
              ),
              innerPadding: valueOrDefault<double>(
                widget!.btnInnerPadding,
                5.0,
              ),
              buttonColor: valueOrDefault<Color>(
                widget!.btnColor,
                Colors.white,
              ),
              isGradient: false,
              buttonIcon: widget!.leftButtonnIcon,
              isDisabled: false,
              onTapAction: () async {
                await widget.leftButtonAction?.call();
              },
            ),
          ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Builder(
                    builder: (context) {
                      if (widget!.isRegularHeader) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              valueOrDefault<String>(
                                widget!.header,
                                'Header',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            if (widget!.subText != null &&
                                widget!.subText != '')
                              Expanded(
                                child: Text(
                                  valueOrDefault<String>(
                                    widget!.subText,
                                    'SubText',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ),
                          ],
                        );
                      } else {
                        return Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              width: 44.0,
                              height: 44.0,
                              decoration: BoxDecoration(),
                              child: wrapWithModel(
                                model: _model.aIBubbleLottieModel,
                                updateCallback: () => safeSetState(() {}),
                                child: AIBubbleLottieWidget(
                                  lottieHeight: 44.0,
                                  lottieWidth: 44.0,
                                  isAutoAnimate: true,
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
                                    children: [
                                      Text(
                                        valueOrDefault<String>(
                                          widget!.headerAI,
                                          'From ',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .textSecondary,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                      GradientText(
                                        valueOrDefault<String>(
                                          widget!.headerAIGradient,
                                          'AI Analysis',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              letterSpacing: 0.0,
                                            ),
                                        colors: [
                                          Color(0xFFAF4DBC),
                                          Color(0xFFFFBC48)
                                        ],
                                        gradientDirection:
                                            GradientDirection.ltr,
                                        gradientType: GradientType.linear,
                                      ),
                                    ],
                                  ),
                                  if (widget!.subText != null &&
                                      widget!.subText != '')
                                    Text(
                                      valueOrDefault<String>(
                                        widget!.subText,
                                        'Exercise Library',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                ],
                              ),
                            ),
                          ].divide(SizedBox(width: 4.0)),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        if (widget!.centerButtonIcon != null)
          wrapWithModel(
            model: _model.centerButtonModel,
            updateCallback: () => safeSetState(() {}),
            child: IconButtonWidget(
              buttonDiameter: valueOrDefault<double>(
                widget!.btnDiameter,
                44.0,
              ),
              borderColor: valueOrDefault<Color>(
                widget!.btnBorderColor,
                FlutterFlowTheme.of(context).gray400,
              ),
              innerPadding: valueOrDefault<double>(
                widget!.btnInnerPadding,
                5.0,
              ),
              buttonColor: valueOrDefault<Color>(
                widget!.btnColor,
                Colors.white,
              ),
              isGradient: false,
              buttonIcon: widget!.centerButtonIcon,
              onTapAction: () async {
                await widget.centerButtonAction?.call();
              },
            ),
          ),
        if (widget!.rightButtonIcon != null)
          wrapWithModel(
            model: _model.rightButtonModel,
            updateCallback: () => safeSetState(() {}),
            child: IconButtonWidget(
              buttonDiameter: valueOrDefault<double>(
                widget!.btnDiameter,
                44.0,
              ),
              borderColor: valueOrDefault<Color>(
                widget!.btnBorderColor,
                FlutterFlowTheme.of(context).gray400,
              ),
              innerPadding: valueOrDefault<double>(
                widget!.btnInnerPadding,
                5.0,
              ),
              buttonColor: valueOrDefault<Color>(
                widget!.btnColor,
                Colors.white,
              ),
              isGradient: false,
              buttonIcon: widget!.rightButtonIcon,
              onTapAction: () async {
                await widget.rightButtonAction?.call();
              },
            ),
          ),
        if (widget!.showGridListButton)
          Builder(
            builder: (context) {
              if (widget!.isListView) {
                return Visibility(
                  visible: widget!.listButtonIcon != null,
                  child: wrapWithModel(
                    model: _model.listButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    child: IconButtonWidget(
                      buttonDiameter: valueOrDefault<double>(
                        widget!.btnDiameter,
                        44.0,
                      ),
                      borderColor: valueOrDefault<Color>(
                        widget!.btnBorderColor,
                        FlutterFlowTheme.of(context).gray400,
                      ),
                      innerPadding: valueOrDefault<double>(
                        widget!.btnInnerPadding,
                        5.0,
                      ),
                      buttonColor: valueOrDefault<Color>(
                        widget!.btnColor,
                        Colors.white,
                      ),
                      isGradient: false,
                      buttonIcon: widget!.listButtonIcon,
                      onTapAction: () async {
                        await widget.gridListButtonAction?.call();
                      },
                    ),
                  ),
                );
              } else {
                return Visibility(
                  visible: widget!.gridButtonIcon != null,
                  child: wrapWithModel(
                    model: _model.gridButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    child: IconButtonWidget(
                      buttonDiameter: valueOrDefault<double>(
                        widget!.btnDiameter,
                        44.0,
                      ),
                      borderColor: valueOrDefault<Color>(
                        widget!.btnBorderColor,
                        FlutterFlowTheme.of(context).gray400,
                      ),
                      innerPadding: valueOrDefault<double>(
                        widget!.btnInnerPadding,
                        5.0,
                      ),
                      buttonColor: valueOrDefault<Color>(
                        widget!.btnColor,
                        Colors.white,
                      ),
                      isGradient: false,
                      buttonIcon: widget!.gridButtonIcon,
                      onTapAction: () async {
                        await widget.gridListButtonAction?.call();
                      },
                    ),
                  ),
                );
              }
            },
          ),
        if (widget!.playButtonIcon != null)
          wrapWithModel(
            model: _model.playButtonModel,
            updateCallback: () => safeSetState(() {}),
            child: IconButtonWidget(
              buttonDiameter: valueOrDefault<double>(
                widget!.btnDiameter,
                44.0,
              ),
              borderColor: valueOrDefault<Color>(
                widget!.btnBorderColor,
                FlutterFlowTheme.of(context).gray400,
              ),
              innerPadding: valueOrDefault<double>(
                widget!.btnInnerPadding,
                5.0,
              ),
              buttonColor: valueOrDefault<Color>(
                widget!.btnColor,
                Colors.white,
              ),
              isGradient: true,
              buttonIcon: widget!.playButtonIcon,
              gradientColor1: FlutterFlowTheme.of(context).buttonPrimary1,
              gradientColor2: FlutterFlowTheme.of(context).buttonPrimary2,
              isDisabled: false,
              onTapAction: () async {
                await widget.playButtonAction?.call();
              },
            ),
          ),
      ].divide(SizedBox(width: 8.0)),
    );
  }
}

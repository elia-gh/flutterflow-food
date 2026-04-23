import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'routine_chart_model.dart';
export 'routine_chart_model.dart';

class RoutineChartWidget extends StatefulWidget {
  const RoutineChartWidget({
    super.key,
    double? borderRadius,
    Color? containerbgcolor,
    Color? containerbordercolor,
    double? borderthickness,
    double? innderpadding,
    Color? mainCointainerBgColor,
    this.containerHeight,
    this.containerWidth,
    bool? showBorder,
    this.containerbgcolor2,
    this.contentPadding,
    this.leftMainText,
    this.leftMainTextColor,
    this.leftMainTextSize,
    this.rightMainText,
    this.rightMainTextColor,
    this.rightMainTextSize,
    this.leftTextLabel,
    this.leftTextLabelColor,
    this.leftTextLabelSize,
    this.rightTextLabel,
    this.rightTextLabelColor,
    this.rightTextLabelSize,
    this.leftIcon,
    this.rightIcon,
    bool? showInnerBorder,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.containerbgcolor = containerbgcolor ?? Colors.white,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.borderthickness = borderthickness ?? 2.0,
        this.innderpadding = innderpadding ?? 8.0,
        this.mainCointainerBgColor =
            mainCointainerBgColor ?? const Color(0x33FFFFFF),
        this.showBorder = showBorder ?? true,
        this.showInnerBorder = showInnerBorder ?? false;

  final double borderRadius;
  final Color containerbgcolor;
  final Color containerbordercolor;
  final double borderthickness;
  final double innderpadding;
  final Color mainCointainerBgColor;
  final double? containerHeight;
  final double? containerWidth;
  final bool showBorder;
  final Color? containerbgcolor2;
  final double? contentPadding;
  final String? leftMainText;
  final Color? leftMainTextColor;
  final double? leftMainTextSize;
  final String? rightMainText;
  final Color? rightMainTextColor;
  final double? rightMainTextSize;
  final String? leftTextLabel;
  final Color? leftTextLabelColor;
  final double? leftTextLabelSize;
  final String? rightTextLabel;
  final Color? rightTextLabelColor;
  final double? rightTextLabelSize;
  final Widget? leftIcon;
  final Widget? rightIcon;
  final bool showInnerBorder;

  @override
  State<RoutineChartWidget> createState() => _RoutineChartWidgetState();
}

class _RoutineChartWidgetState extends State<RoutineChartWidget> {
  late RoutineChartModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RoutineChartModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: valueOrDefault<double>(
        widget!.containerWidth,
        343.0,
      ),
      height: widget!.containerHeight,
      decoration: BoxDecoration(
        color: valueOrDefault<Color>(
          widget!.mainCointainerBgColor,
          FlutterFlowTheme.of(context).bGSubcardPrimary,
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          12.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerbordercolor,
            FlutterFlowTheme.of(context).strokeTertiary,
          ),
          width: valueOrDefault<double>(
            widget!.borderthickness,
            2.0,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.showBorder == true
              ? valueOrDefault<double>(
                  widget!.innderpadding,
                  8.0,
                )
              : 0.0,
          8.0,
        )),
        child: Container(
          width: 100.0,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                valueOrDefault<Color>(
                  widget!.containerbgcolor,
                  FlutterFlowTheme.of(context).bGCardPrimary1,
                ),
                valueOrDefault<Color>(
                  widget!.containerbgcolor2,
                  FlutterFlowTheme.of(context).bGCardPrimary2,
                )
              ],
              stops: [0.0, 0.6],
              begin: AlignmentDirectional(-1.0, 0.87),
              end: AlignmentDirectional(1.0, -0.87),
            ),
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              widget!.borderRadius,
              12.0,
            )),
            border: Border.all(
              color: valueOrDefault<Color>(
                widget!.containerbordercolor,
                FlutterFlowTheme.of(context).strokeTertiary,
              ),
              width: widget!.showInnerBorder ? 2.0 : 0.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(valueOrDefault<double>(
              widget!.contentPadding,
              12.0,
            )),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      wrapWithModel(
                        model: _model.iconButtonModel1,
                        updateCallback: () => safeSetState(() {}),
                        child: IconButtonWidget(
                          buttonDiameter: 34.0,
                          borderColor: FlutterFlowTheme.of(context)
                              .strokeButtonSecondary,
                          innerPadding: 1.89,
                          buttonColor:
                              FlutterFlowTheme.of(context).bGPopupGradientTop,
                          isGradient: true,
                          buttonIcon: widget!.leftIcon,
                          gradientColor1:
                              FlutterFlowTheme.of(context).bGPopupGradientTop,
                          gradientColor2: FlutterFlowTheme.of(context)
                              .bGPopupGradientBottom,
                          isDisabled: false,
                          onTapAction: () async {},
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              widget!.leftMainText,
                              '0 min',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.leftMainTextColor,
                                    FlutterFlowTheme.of(context).primaryText,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.leftMainTextSize,
                                    16.0,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                          Text(
                            valueOrDefault<String>(
                              widget!.leftTextLabel,
                              'DURATION',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.leftTextLabelColor,
                                    FlutterFlowTheme.of(context).secondaryText,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.leftTextLabelSize,
                                    10.0,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                        ].divide(SizedBox(height: 4.0)),
                      ),
                    ].divide(SizedBox(width: 6.0)),
                  ),
                ),
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      wrapWithModel(
                        model: _model.iconButtonModel2,
                        updateCallback: () => safeSetState(() {}),
                        child: IconButtonWidget(
                          buttonDiameter: 34.0,
                          borderColor: FlutterFlowTheme.of(context)
                              .strokeButtonSecondary,
                          innerPadding: 1.89,
                          buttonColor:
                              FlutterFlowTheme.of(context).bGPopupGradientTop,
                          isGradient: true,
                          buttonIcon: widget!.rightIcon,
                          gradientColor1:
                              FlutterFlowTheme.of(context).bGPopupGradientTop,
                          gradientColor2: FlutterFlowTheme.of(context)
                              .bGPopupGradientBottom,
                          isDisabled: false,
                          onTapAction: () async {},
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              widget!.rightMainText,
                              '0',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.rightMainTextColor,
                                    FlutterFlowTheme.of(context).primaryText,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.rightMainTextSize,
                                    16.0,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                          Text(
                            valueOrDefault<String>(
                              widget!.rightTextLabel,
                              'ACTIONS',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.rightTextLabelColor,
                                    FlutterFlowTheme.of(context).textSecondary,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.rightTextLabelSize,
                                    10.0,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                        ].divide(SizedBox(height: 4.0)),
                      ),
                    ].divide(SizedBox(width: 6.0)),
                  ),
                ),
              ].divide(SizedBox(width: 10.0)),
            ),
          ),
        ),
      ),
    );
  }
}

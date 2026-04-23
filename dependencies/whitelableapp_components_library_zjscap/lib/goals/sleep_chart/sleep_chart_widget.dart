import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'sleep_chart_model.dart';
export 'sleep_chart_model.dart';

class SleepChartWidget extends StatefulWidget {
  const SleepChartWidget({
    super.key,
    this.containerRadius,
    this.containerColor,
    this.innerPadding,
    this.iconLeft,
    this.iconRight,
    this.leftLabel,
    this.leftSublabel,
    this.rightLabel,
    this.rightSublabel,
    this.labelSize,
    this.labelColor,
    this.sublabelSize,
    this.sublabelColor,
    this.containerWidth,
    this.containerHeight,
    this.lightWidth,
    this.deepWidth,
    this.remWidth,
    this.lightValue,
    this.deepValue,
    this.remValue,
  });

  final double? containerRadius;
  final Color? containerColor;
  final double? innerPadding;
  final Widget? iconLeft;
  final Widget? iconRight;
  final String? leftLabel;
  final String? leftSublabel;
  final String? rightLabel;
  final String? rightSublabel;
  final double? labelSize;
  final Color? labelColor;
  final double? sublabelSize;
  final Color? sublabelColor;
  final double? containerWidth;
  final double? containerHeight;
  final double? lightWidth;
  final double? deepWidth;
  final double? remWidth;
  final String? lightValue;
  final String? deepValue;
  final String? remValue;

  @override
  State<SleepChartWidget> createState() => _SleepChartWidgetState();
}

class _SleepChartWidgetState extends State<SleepChartWidget> {
  late SleepChartModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SleepChartModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget!.containerWidth,
      height: widget!.containerHeight,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: FlutterFlowTheme.of(context).dropShadowM,
            offset: Offset(
              2.0,
              2.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).cardGradient1,
            FlutterFlowTheme.of(context).cardGradient2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, -0.87),
          end: AlignmentDirectional(1.0, 0.87),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.innerPadding,
          12.0,
        )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            innerPadding: 1.5,
                            isGradient: true,
                            buttonIcon: Icon(
                              FFIcons.kbed,
                              color: FlutterFlowTheme.of(context).iconPrimary,
                              size: 14.0,
                            ),
                            gradientColor1:
                                FlutterFlowTheme.of(context).bGPopupGradientTop,
                            gradientColor2: FlutterFlowTheme.of(context)
                                .bGPopupGradientBottom,
                            isDisabled: false,
                            buttonGradientColorLeft:
                                FlutterFlowTheme.of(context).bGPopupGradientTop,
                            buttonGradientColorRight:
                                FlutterFlowTheme.of(context)
                                    .bGPopupGradientBottom,
                            onTapAction: () async {},
                          ),
                        ),
                        Flexible(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget!.leftLabel != null &&
                                  widget!.leftLabel != '')
                                Text(
                                  valueOrDefault<String>(
                                    widget!.leftLabel,
                                    '7h 15 min',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              if (widget!.leftSublabel != null &&
                                  widget!.leftSublabel != '')
                                Text(
                                  valueOrDefault<String>(
                                    widget!.leftSublabel,
                                    'TUESDAY 14 APRIL, 2025',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        color: FlutterFlowTheme.of(context)
                                            .textSecondary,
                                        fontSize: 10.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                            ],
                          ),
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
                            innerPadding: 1.5,
                            isGradient: true,
                            buttonIcon: Icon(
                              FFIcons.ktrophy,
                              color: FlutterFlowTheme.of(context).iconPrimary,
                              size: 14.0,
                            ),
                            gradientColor1:
                                FlutterFlowTheme.of(context).bGPopupGradientTop,
                            gradientColor2: FlutterFlowTheme.of(context)
                                .bGPopupGradientBottom,
                            isDisabled: false,
                            buttonGradientColorLeft:
                                FlutterFlowTheme.of(context).bGPopupGradientTop,
                            buttonGradientColorRight:
                                FlutterFlowTheme.of(context)
                                    .bGPopupGradientBottom,
                            onTapAction: () async {},
                          ),
                        ),
                        Flexible(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget!.rightLabel != null &&
                                  widget!.rightLabel != '')
                                Text(
                                  valueOrDefault<String>(
                                    widget!.rightLabel,
                                    '62%',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              if (widget!.rightSublabel != null &&
                                  widget!.rightSublabel != '')
                                Text(
                                  valueOrDefault<String>(
                                    widget!.rightSublabel,
                                    'OVERALL QUALITY',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        color: FlutterFlowTheme.of(context)
                                            .textSecondary,
                                        fontSize: 10.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                            ],
                          ),
                        ),
                      ].divide(SizedBox(width: 6.0)),
                    ),
                  ),
                ].divide(SizedBox(width: 6.0)),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: MediaQuery.sizeOf(context).width *
                      valueOrDefault<double>(
                        widget!.lightWidth,
                        0.50,
                      ),
                  height: 42.0,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        FlutterFlowTheme.of(context).buttonPrimary1,
                        FlutterFlowTheme.of(context).linearGradient0
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(-1.0, 0.87),
                      end: AlignmentDirectional(1.0, -0.87),
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12.0),
                      topRight: Radius.circular(6.0),
                      bottomLeft: Radius.circular(12.0),
                      bottomRight: Radius.circular(6.0),
                    ),
                    border: Border.all(
                      color: Color(0x19000000),
                      width: 1.34,
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.sizeOf(context).width *
                      valueOrDefault<double>(
                        widget!.deepWidth,
                        0.10,
                      ),
                  height: 42.0,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF874627), Color(0xFF874627)],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(-1.0, 0.0),
                      end: AlignmentDirectional(1.0, 0),
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(6.0),
                      topRight: Radius.circular(6.0),
                      bottomLeft: Radius.circular(6.0),
                      bottomRight: Radius.circular(6.0),
                    ),
                    border: Border.all(
                      color: Color(0x19000000),
                      width: 1.34,
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.sizeOf(context).width *
                      valueOrDefault<double>(
                        widget!.remWidth,
                        0.20,
                      ),
                  height: 42.0,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        FlutterFlowTheme.of(context).graphsPurple100,
                        FlutterFlowTheme.of(context).graphsPurple0
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(-1.0, 0.0),
                      end: AlignmentDirectional(1.0, 0),
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(6.0),
                      topRight: Radius.circular(12.0),
                      bottomLeft: Radius.circular(6.0),
                      bottomRight: Radius.circular(12.0),
                    ),
                    border: Border.all(
                      color: Color(0x19000000),
                      width: 1.34,
                    ),
                  ),
                ),
              ].divide(SizedBox(width: 4.0)),
            ),
            Flexible(
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 10.0,
                          height: 10.0,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                FlutterFlowTheme.of(context).buttonPrimary1,
                                FlutterFlowTheme.of(context).linearGradient0
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, 1.0),
                              end: AlignmentDirectional(0, -1.0),
                            ),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              'Light',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                            Text(
                              valueOrDefault<String>(
                                widget!.lightValue,
                                '60%',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 10.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ].divide(SizedBox(width: 4.0)),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 10.0,
                          height: 10.0,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFF874627), Color(0xFF874627)],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, 1.0),
                              end: AlignmentDirectional(0, -1.0),
                            ),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              'Deep',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                            Text(
                              valueOrDefault<String>(
                                widget!.lightValue,
                                '60%',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 10.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ].divide(SizedBox(width: 4.0)),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 10.0,
                          height: 10.0,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                FlutterFlowTheme.of(context).graphsPurple100,
                                FlutterFlowTheme.of(context).graphsPurple0
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, 1.0),
                              end: AlignmentDirectional(0, -1.0),
                            ),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              'REM',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                            Text(
                              valueOrDefault<String>(
                                widget!.lightValue,
                                '60%',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 10.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ].divide(SizedBox(width: 4.0)),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                  ),
                ],
              ),
            ),
          ].divide(SizedBox(height: 12.0)),
        ),
      ),
    );
  }
}

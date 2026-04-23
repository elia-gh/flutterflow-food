import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'sleep_goal_model.dart';
export 'sleep_goal_model.dart';

class SleepGoalWidget extends StatefulWidget {
  const SleepGoalWidget({
    super.key,
    this.containerRadius,
    this.containerColor,
    this.innerPadding,
    this.goalName,
    this.sublabel,
    this.status,
    this.goalPercentageValue,
    bool? showProgressBar,
    this.targetLabel,
    this.containerWidth,
    this.containerHeight,
    this.barColorStart,
    this.barColorEnd,
    this.progressIcon,
    this.progressBarTextBottom,
    this.linkButtonText,
    this.linkButtonIcon,
    this.linkButtonAction,
    this.goalLabelColor,
    this.lineGraphDataX1,
    this.lineGraphDataY1,
    this.goalLabelLeft,
    this.goalLabelRight,
    this.goalValueLeft,
    this.goalValueRight,
    this.goalType,
    this.lineGraphDataX2,
    this.lineGraphDataY2,
    this.labelIcon,
    this.goalIcon,
    bool? linkButtonIsVisible,
  })  : this.showProgressBar = showProgressBar ?? false,
        this.linkButtonIsVisible = linkButtonIsVisible ?? false;

  final double? containerRadius;
  final Color? containerColor;
  final double? innerPadding;
  final String? goalName;
  final String? sublabel;
  final String? status;
  final double? goalPercentageValue;
  final bool showProgressBar;
  final String? targetLabel;
  final double? containerWidth;
  final double? containerHeight;
  final Color? barColorStart;
  final Color? barColorEnd;
  final Widget? progressIcon;
  final String? progressBarTextBottom;
  final String? linkButtonText;
  final Widget? linkButtonIcon;
  final Future Function()? linkButtonAction;
  final Color? goalLabelColor;
  final List<int>? lineGraphDataX1;
  final List<int>? lineGraphDataY1;
  final String? goalLabelLeft;
  final String? goalLabelRight;
  final String? goalValueLeft;
  final String? goalValueRight;
  final String? goalType;
  final List<int>? lineGraphDataX2;
  final List<int>? lineGraphDataY2;
  final Widget? labelIcon;
  final Widget? goalIcon;
  final bool linkButtonIsVisible;

  @override
  State<SleepGoalWidget> createState() => _SleepGoalWidgetState();
}

class _SleepGoalWidgetState extends State<SleepGoalWidget> {
  late SleepGoalModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SleepGoalModel());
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
          16.0,
        )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    wrapWithModel(
                      model: _model.iconButtonModel,
                      updateCallback: () => safeSetState(() {}),
                      child: IconButtonWidget(
                        buttonDiameter: 34.0,
                        borderColor:
                            FlutterFlowTheme.of(context).strokeButtonSecondary,
                        innerPadding: 1.5,
                        isGradient: true,
                        buttonIcon: widget!.goalIcon,
                        gradientColor1:
                            FlutterFlowTheme.of(context).bGPopupGradientTop,
                        gradientColor2:
                            FlutterFlowTheme.of(context).bGPopupGradientBottom,
                        isDisabled: false,
                        buttonGradientColorLeft:
                            FlutterFlowTheme.of(context).bGPopupGradientTop,
                        buttonGradientColorRight:
                            FlutterFlowTheme.of(context).bGPopupGradientBottom,
                        onTapAction: () async {},
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            if (widget!.goalName != null &&
                                widget!.goalName != '')
                              Text(
                                valueOrDefault<String>(
                                  widget!.goalName,
                                  'Goal Name',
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
                            if (widget!.labelIcon != null) widget!.labelIcon!,
                          ].divide(SizedBox(width: 6.0)),
                        ),
                        if (widget!.sublabel != null && widget!.sublabel != '')
                          Text(
                            valueOrDefault<String>(
                              widget!.sublabel,
                              'Keep active for 5 days to your goal',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                      ],
                    ),
                  ].divide(SizedBox(width: 6.0)),
                ),
                if (widget!.linkButtonIsVisible)
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      await widget.linkButtonAction?.call();
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        GradientText(
                          valueOrDefault<String>(
                            widget!.linkButtonText,
                            'Change Your Goal',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                          colors: [
                            FlutterFlowTheme.of(context).buttonPrimary1,
                            FlutterFlowTheme.of(context).buttonPrimary2
                          ],
                          gradientDirection: GradientDirection.ltr,
                          gradientType: GradientType.linear,
                        ),
                        widget!.linkButtonIcon!,
                      ].divide(SizedBox(width: 4.0)),
                    ),
                  ),
              ],
            ),
            Builder(
              builder: (context) {
                if (widget!.showProgressBar == true) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: 6.0,
                                  height: 6.0,
                                  decoration: BoxDecoration(
                                    color: valueOrDefault<Color>(
                                      widget!.barColorEnd,
                                      FlutterFlowTheme.of(context).grayWhite,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: widget!.progressIcon!,
                                ),
                                if (widget!.targetLabel != null &&
                                    widget!.targetLabel != '')
                                  Flexible(
                                    child: Text(
                                      valueOrDefault<String>(
                                        widget!.targetLabel,
                                        'Last Night: 7h 15m',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            color: FlutterFlowTheme.of(context)
                                                .textSecondary,
                                            fontSize: 12.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                          ),
                                    ),
                                  ),
                              ].divide(SizedBox(width: 6.0)),
                            ),
                          ),
                          if (widget!.goalPercentageValue != null)
                            Text(
                              '${widget!.goalPercentageValue?.toString()}%',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textPrimary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                        ].divide(SizedBox(width: 4.0)),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 6.0, 0.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: LinearPercentIndicator(
                                percent: (widget!.goalPercentageValue!) / 100,
                                lineHeight: 10.0,
                                animation: true,
                                animateFromLastPercent: true,
                                progressColor: widget!.barColorEnd,
                                backgroundColor: FlutterFlowTheme.of(context)
                                    .inactiveProgressbar,
                                barRadius: Radius.circular(50.0),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (widget!.progressBarTextBottom != null &&
                          widget!.progressBarTextBottom != '')
                        Align(
                          alignment: AlignmentDirectional(1.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 2.0, 0.0, 0.0),
                            child: Text(
                              valueOrDefault<String>(
                                widget!.progressBarTextBottom,
                                'Your Goal: 8h 30m',
                              ),
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ),
                        ),
                    ].divide(SizedBox(height: 2.0)),
                  );
                } else {
                  return Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 13.0, 0.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    valueOrDefault<String>(
                                      widget!.goalValueLeft,
                                      '90',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          fontSize: 32.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                        ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 5.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        widget!.goalType,
                                        '%',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                          ),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ),
                            Text(
                              valueOrDefault<String>(
                                widget!.goalLabelLeft,
                                'SELF SCORE',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.goalLabelColor,
                                      FlutterFlowTheme.of(context)
                                          .textSecondary,
                                    ),
                                    fontSize: 14.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 13.0, 0.0, 0.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    valueOrDefault<String>(
                                      widget!.goalValueRight,
                                      '85',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          fontSize: 32.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                        ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 5.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        widget!.goalType,
                                        '%',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                          ),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ),
                            Text(
                              valueOrDefault<String>(
                                widget!.goalLabelRight,
                                'AUTO SCORE',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.goalLabelColor,
                                      FlutterFlowTheme.of(context)
                                          .textSecondary,
                                    ),
                                    fontSize: 14.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        child: Container(
                          height: 40.0,
                          child: FlutterFlowLineChart(
                            data: [
                              FFLineChartData(
                                xData: widget!.lineGraphDataX1!,
                                yData: widget!.lineGraphDataY1!,
                                settings: LineChartBarData(
                                  color: Color(0xFF009A51),
                                  barWidth: 2.0,
                                  isCurved: true,
                                  dotData: FlDotData(show: false),
                                ),
                              ),
                              FFLineChartData(
                                xData: widget!.lineGraphDataX2!,
                                yData: widget!.lineGraphDataY2!,
                                settings: LineChartBarData(
                                  color: Color(0xFFD79900),
                                  barWidth: 2.0,
                                  isCurved: true,
                                  dotData: FlDotData(show: false),
                                ),
                              )
                            ],
                            chartStylingInfo: ChartStylingInfo(
                              backgroundColor: Color(0x0014181B),
                              showBorder: false,
                            ),
                            axisBounds: AxisBounds(),
                            xAxisLabelInfo: AxisLabelInfo(
                              reservedSize: 32.0,
                            ),
                            yAxisLabelInfo: AxisLabelInfo(
                              reservedSize: 40.0,
                            ),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 10.0)),
                  );
                }
              },
            ),
          ].divide(SizedBox(height: 8.0)),
        ),
      ),
    );
  }
}

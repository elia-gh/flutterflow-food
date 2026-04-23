import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'progress_comparison_card_model.dart';
export 'progress_comparison_card_model.dart';

class ProgressComparisonCardWidget extends StatefulWidget {
  const ProgressComparisonCardWidget({
    super.key,
    this.status,
    this.title,
    this.subStatus,
    this.statusPercentage,
    this.subStatusPercentage,
    this.unit,
    this.borderColor,
    this.containerGradientColorLeft,
    this.containerGradientColorRight,
  });

  final String? status;
  final String? title;
  final String? subStatus;
  final double? statusPercentage;
  final double? subStatusPercentage;
  final String? unit;
  final Color? borderColor;
  final Color? containerGradientColorLeft;
  final Color? containerGradientColorRight;

  @override
  State<ProgressComparisonCardWidget> createState() =>
      _ProgressComparisonCardWidgetState();
}

class _ProgressComparisonCardWidgetState
    extends State<ProgressComparisonCardWidget> {
  late ProgressComparisonCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProgressComparisonCardModel());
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
        boxShadow: [
          BoxShadow(
            blurRadius: 14.0,
            color: Color(0x053A0C38),
            offset: Offset(
              0.0,
              10.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.containerGradientColorLeft,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.containerGradientColorRight,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          valueOrDefault<String>(
                            widget!.title,
                            'Food',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: FlutterFlowTheme.of(context).textPrimary,
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                                lineHeight: 1.5,
                              ),
                        ),
                      ),
                    ].divide(SizedBox(width: 4.0)),
                  ),
                  Stack(
                    children: [
                      LinearPercentIndicator(
                        percent: widget!.statusPercentage!,
                        lineHeight: 20.0,
                        animation: true,
                        animateFromLastPercent: true,
                        progressColor: widget!.status == 'Before'
                            ? FlutterFlowTheme.of(context).badgeOrange
                            : FlutterFlowTheme.of(context).badgeGreen,
                        backgroundColor:
                            Theme.of(context).brightness == Brightness.light
                                ? FlutterFlowTheme.of(context).gray200
                                : FlutterFlowTheme.of(context).orange350,
                        barRadius: Radius.circular(20.0),
                        padding: EdgeInsets.zero,
                      ),
                      Container(
                        height: 20.0,
                        decoration: BoxDecoration(),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                valueOrDefault<String>(
                                  widget!.status,
                                  'Before',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context).info,
                                      fontSize: 12.0,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                              Text(
                                ((widget!.statusPercentage!) * 100).toString() +
                                    (widget!.unit!),
                                style: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context).info,
                                      fontSize: 12.0,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      LinearPercentIndicator(
                        percent: widget!.subStatusPercentage!,
                        lineHeight: 20.0,
                        animation: true,
                        animateFromLastPercent: true,
                        progressColor: widget!.subStatus == 'After'
                            ? FlutterFlowTheme.of(context).badgeGreen
                            : FlutterFlowTheme.of(context).badgeOrange,
                        backgroundColor:
                            Theme.of(context).brightness == Brightness.light
                                ? FlutterFlowTheme.of(context).gray200
                                : FlutterFlowTheme.of(context).green350,
                        barRadius: Radius.circular(20.0),
                        padding: EdgeInsets.zero,
                      ),
                      Container(
                        height: 20.0,
                        decoration: BoxDecoration(),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                valueOrDefault<String>(
                                  widget!.subStatus,
                                  'After',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context).info,
                                      fontSize: 12.0,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                              Text(
                                ((widget!.subStatusPercentage!) * 100)
                                        .toString() +
                                    (widget!.unit!),
                                style: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context).info,
                                      fontSize: 12.0,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ].divide(SizedBox(height: 12.0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

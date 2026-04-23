import '/badges/circle_badge_percentage/circle_badge_percentage_widget.dart';
import '/badges/status_badge_colored_bg/status_badge_colored_bg_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'card_status_badge_model.dart';
export 'card_status_badge_model.dart';

class CardStatusBadgeWidget extends StatefulWidget {
  const CardStatusBadgeWidget({
    super.key,
    required this.status,
    required this.percentageValue,
    bool? showInnerCircleWhite,
  }) : this.showInnerCircleWhite = showInnerCircleWhite ?? false;

  final String? status;
  final double? percentageValue;
  final bool showInnerCircleWhite;

  @override
  State<CardStatusBadgeWidget> createState() => _CardStatusBadgeWidgetState();
}

class _CardStatusBadgeWidgetState extends State<CardStatusBadgeWidget> {
  late CardStatusBadgeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CardStatusBadgeModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 62.0,
      height: 62.0,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
      ),
      child: Stack(
        alignment: AlignmentDirectional(0.0, 1.0),
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
            child: Container(
              width: 62.0,
              height: 62.0,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xE5F5F7F9),
                    FlutterFlowTheme.of(context).gray200
                  ],
                  stops: [0.0, 1.0],
                  begin: AlignmentDirectional(-1.0, 0.0),
                  end: AlignmentDirectional(1.0, 0),
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: FlutterFlowTheme.of(context).iconButtonOutline,
                  width: 1.0,
                ),
              ),
              child: Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Stack(
                  children: [
                    if (widget!.showInnerCircleWhite == true)
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Padding(
                          padding: EdgeInsets.all(2.0),
                          child: Container(
                            width: 58.0,
                            height: 58.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).iconWhite,
                              shape: BoxShape.circle,
                            ),
                            child: Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Stack(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                children: [
                                  wrapWithModel(
                                    model: _model.circleBadgePercentageModel1,
                                    updateCallback: () => safeSetState(() {}),
                                    child: CircleBadgePercentageWidget(
                                      progress: valueOrDefault<double>(
                                        widget!.percentageValue,
                                        1.0,
                                      ),
                                      value: widget!.status,
                                      type: 'large',
                                      showLabel: false,
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${valueOrDefault<String>(
                                          widget!.percentageValue?.toString(),
                                          '10',
                                        )}%',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grayBlack,
                                              fontSize: 10.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                      Text(
                                        'MATCH',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grayBlack,
                                              fontSize: 5.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    if (widget!.showInnerCircleWhite == true ? false : true)
                      Stack(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        children: [
                          wrapWithModel(
                            model: _model.circleBadgePercentageModel2,
                            updateCallback: () => safeSetState(() {}),
                            child: CircleBadgePercentageWidget(
                              progress: valueOrDefault<double>(
                                widget!.percentageValue,
                                1.0,
                              ),
                              value: widget!.status,
                              type: 'large',
                              showLabel: false,
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${valueOrDefault<String>(
                                  widget!.percentageValue?.toString(),
                                  '10',
                                )}%',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .grayBlack,
                                      fontSize: 10.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              Text(
                                'MATCH',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .grayBlack,
                                      fontSize: 5.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
          wrapWithModel(
            model: _model.statusBadgeColoredBgModel,
            updateCallback: () => safeSetState(() {}),
            child: StatusBadgeColoredBgWidget(
              status: widget!.status!,
            ),
          ),
        ],
      ),
    );
  }
}

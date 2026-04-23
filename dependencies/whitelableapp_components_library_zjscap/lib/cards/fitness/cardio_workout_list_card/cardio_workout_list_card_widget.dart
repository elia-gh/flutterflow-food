import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'cardio_workout_list_card_model.dart';
export 'cardio_workout_list_card_model.dart';

class CardioWorkoutListCardWidget extends StatefulWidget {
  const CardioWorkoutListCardWidget({
    super.key,
    this.percentageValue,
    this.status,
    this.label,
    this.reps,
    this.rest,
    this.imageUrl,
    this.moreOnTapAction,
    this.favOnTapAction,
    this.cardOnTapAction,
  });

  final double? percentageValue;
  final String? status;
  final String? label;
  final int? reps;
  final int? rest;
  final String? imageUrl;
  final Future Function()? moreOnTapAction;
  final Future Function()? favOnTapAction;
  final Future Function()? cardOnTapAction;

  @override
  State<CardioWorkoutListCardWidget> createState() =>
      _CardioWorkoutListCardWidgetState();
}

class _CardioWorkoutListCardWidgetState
    extends State<CardioWorkoutListCardWidget> {
  late CardioWorkoutListCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CardioWorkoutListCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.cardOnTapAction?.call();
      },
      child: Container(
        width: double.infinity,
        height: 100.0,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: FlutterFlowTheme.of(context).dropShadowS2,
              offset: Offset(
                2.0,
                2.0,
              ),
            )
          ],
          gradient: LinearGradient(
            colors: [
              FlutterFlowTheme.of(context).bGCardPrimary1,
              FlutterFlowTheme.of(context).bGCardPrimary2
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(-1.0, 0.0),
            end: AlignmentDirectional(1.0, 0),
          ),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).strokePrimary,
            width: 2.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 14.0, 0.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Container(
                    width: 84.0,
                    height: 84.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).strokeTertiary,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(1.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.network(
                          widget!.imageUrl!,
                          width: 200.0,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        widget!.label,
                        '--',
                      ).maybeHandleOverflow(
                        maxChars: 16,
                        replacement: '…',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            fontSize: 16.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                    Stack(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      children: [
                        LinearPercentIndicator(
                          percent: (widget!.percentageValue!) / 100,
                          lineHeight: 24.0,
                          animation: true,
                          animateFromLastPercent: true,
                          progressColor: valueOrDefault<Color>(
                            () {
                              if (widget!.status == 'Excellent') {
                                return FlutterFlowTheme.of(context).badgeGreen;
                              } else if ((widget!.status == 'Sometimes') ||
                                  (widget!.status == 'Poor')) {
                                return FlutterFlowTheme.of(context).warningText;
                              } else if (widget!.status == 'Avoid') {
                                return FlutterFlowTheme.of(context).errorText;
                              } else if (widget!.status == 'Insight') {
                                return FlutterFlowTheme.of(context)
                                    .infoSecondary;
                              } else {
                                return FlutterFlowTheme.of(context).badgeGreen;
                              }
                            }(),
                            FlutterFlowTheme.of(context).badgeGreen,
                          ),
                          barRadius: Radius.circular(20.0),
                          padding: EdgeInsets.zero,
                        ),
                        if (widget!.status != null && widget!.status != '')
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 0.0, 0.0),
                            child: Text(
                              valueOrDefault<String>(
                                widget!.status,
                                '--',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 4.0, 0.0),
                          child: Icon(
                            Icons.check,
                            color: FlutterFlowTheme.of(context).iconSecondary,
                            size: 12.0,
                          ),
                        ),
                        Text(
                          '${widget!.reps?.toString()} Reps',
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                fontSize: 12.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 4.0, 0.0),
                          child: Icon(
                            Icons.access_time,
                            color: FlutterFlowTheme.of(context).iconSecondary,
                            size: 12.0,
                          ),
                        ),
                        Text(
                          '${widget!.rest?.toString()}s rest',
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                fontSize: 12.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 0.0, 0.0),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.favOnTapAction?.call();
                  },
                  child: Icon(
                    Icons.favorite,
                    color: FlutterFlowTheme.of(context).iconTertiaryColor,
                    size: 24.0,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 0.0, 0.0),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.moreOnTapAction?.call();
                  },
                  child: Icon(
                    Icons.more_vert,
                    color: FlutterFlowTheme.of(context).iconTertiaryColor,
                    size: 24.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

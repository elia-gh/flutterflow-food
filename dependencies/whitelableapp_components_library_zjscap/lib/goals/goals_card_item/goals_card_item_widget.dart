import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'goals_card_item_model.dart';
export 'goals_card_item_model.dart';

class GoalsCardItemWidget extends StatefulWidget {
  const GoalsCardItemWidget({
    super.key,
    this.containerRadius,
    this.containerColor,
    this.innerPadding,
    this.goalName,
    this.sublabel,
    bool? showTags,
    this.status,
    this.goalPercentageValue,
    bool? showProgressBar,
    this.targetLabel,
    this.containerWidth,
    this.moreOnTapAction,
    this.cardOnTapAction,
    bool? showMoreIcon,
    this.containerHeight,
    this.tags,
  })  : this.showTags = showTags ?? false,
        this.showProgressBar = showProgressBar ?? false,
        this.showMoreIcon = showMoreIcon ?? true;

  final double? containerRadius;
  final Color? containerColor;
  final double? innerPadding;
  final String? goalName;
  final String? sublabel;
  final bool showTags;
  final String? status;
  final double? goalPercentageValue;
  final bool showProgressBar;
  final String? targetLabel;
  final double? containerWidth;
  final Future Function()? moreOnTapAction;
  final Future Function()? cardOnTapAction;
  final bool showMoreIcon;
  final double? containerHeight;
  final List<String>? tags;

  @override
  State<GoalsCardItemWidget> createState() => _GoalsCardItemWidgetState();
}

class _GoalsCardItemWidgetState extends State<GoalsCardItemWidget> {
  late GoalsCardItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GoalsCardItemModel());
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
            16.0,
          )),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget!.tags!.length > 0)
                          Builder(
                            builder: (context) {
                              final tags = widget!.tags
                                      ?.map((e) => e)
                                      .toList()
                                      ?.toList() ??
                                  [];

                              return Row(
                                mainAxisSize: MainAxisSize.max,
                                children:
                                    List.generate(tags.length, (tagsIndex) {
                                  final tagsItem = tags[tagsIndex];
                                  return Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 12.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 4.0,
                                            color: FlutterFlowTheme.of(context)
                                                .dropShadowS2,
                                            offset: Offset(
                                              2.0,
                                              2.0,
                                            ),
                                          )
                                        ],
                                        gradient: LinearGradient(
                                          colors: [
                                            FlutterFlowTheme.of(context)
                                                .cardGradient1,
                                            FlutterFlowTheme.of(context)
                                                .cardGradient2
                                          ],
                                          stops: [0.0, 1.0],
                                          begin:
                                              AlignmentDirectional(-1.0, -0.87),
                                          end: AlignmentDirectional(1.0, 0.87),
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                        border: Border.all(
                                          color: FlutterFlowTheme.of(context)
                                              .strokePrimary,
                                          width: 2.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 4.0, 16.0, 4.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            if (tagsItem == 'AI Generated')
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 4.0, 0.0),
                                                child: Icon(
                                                  Icons.auto_awesome_outlined,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .buttonPrimary1,
                                                  size: 16.0,
                                                ),
                                              ),
                                            Text(
                                              tagsItem,
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    fontFamily:
                                                        'SF Pro Display',
                                                    package:
                                                        'whitelableapp_components_library_zjscap',
                                                    color: tagsItem ==
                                                            'AI Generated'
                                                        ? FlutterFlowTheme.of(
                                                                context)
                                                            .buttonPrimary2
                                                        : FlutterFlowTheme.of(
                                                                context)
                                                            .textSecondary,
                                                    letterSpacing: 0.0,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }).divide(SizedBox(width: 8.0)),
                              );
                            },
                          ),
                        if (widget!.goalName != null && widget!.goalName != '')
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
                                  fontSize: 18.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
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
                  ),
                  if (widget!.showMoreIcon == true)
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        await widget.moreOnTapAction?.call();
                      },
                      child: Icon(
                        Icons.more_vert,
                        color: FlutterFlowTheme.of(context).iconSecondary,
                        size: 24.0,
                      ),
                    ),
                ],
              ),
              Builder(
                builder: (context) {
                  if (widget!.showProgressBar == true) {
                    return Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 38.0, 0.0, 0.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                Icons.radar,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 16.0,
                              ),
                              if (widget!.targetLabel != null &&
                                  widget!.targetLabel != '')
                                Expanded(
                                  child: Text(
                                    valueOrDefault<String>(
                                      widget!.targetLabel,
                                      'Week 4 of 12',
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
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 6.0, 0.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: LinearPercentIndicator(
                                    percent:
                                        (widget!.goalPercentageValue!) / 100,
                                    lineHeight: 10.0,
                                    animation: true,
                                    animateFromLastPercent: true,
                                    progressColor: Color(0xFFD79900),
                                    backgroundColor:
                                        FlutterFlowTheme.of(context)
                                            .inactiveProgressbar,
                                    barRadius: Radius.circular(50.0),
                                    padding: EdgeInsets.zero,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 13.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              formatNumber(
                                widget!.goalPercentageValue,
                                formatType: FormatType.custom,
                                format: '#',
                                locale: '',
                              ),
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
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 5.0),
                              child: Text(
                                '%',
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
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                width: 6.0,
                                height: 28.0,
                                decoration: BoxDecoration(
                                  color: Color(0x32FFFFFF),
                                  borderRadius: BorderRadius.circular(50.0),
                                ),
                              ),
                              Container(
                                width: 6.0,
                                height: 41.0,
                                decoration: BoxDecoration(
                                  color: Color(0x32FFFFFF),
                                  borderRadius: BorderRadius.circular(50.0),
                                ),
                              ),
                              Container(
                                width: 6.0,
                                height: 24.0,
                                decoration: BoxDecoration(
                                  color: Color(0xFFD79900),
                                  borderRadius: BorderRadius.circular(50.0),
                                ),
                              ),
                            ].divide(SizedBox(width: 4.0)),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'workout_medium_list_cards_model.dart';
export 'workout_medium_list_cards_model.dart';

class WorkoutMediumListCardsWidget extends StatefulWidget {
  const WorkoutMediumListCardsWidget({
    super.key,
    this.containerBGColor,
    this.containerRadius,
    this.innerPadding,
    this.imageSize,
    this.imageUrl,
    this.imageRadius,
    this.cardStatus,
    this.cardStatusValue,
    this.subLabel1,
    this.subLabel1Icon,
    this.subLabel2,
    this.subLabel2Icon,
    this.subLabel3,
    this.subLabel3Icon,
    this.subLabel4,
    this.subLabel4Icon,
    this.label,
    bool? showOptionIcon,
    bool? showFavoriteIcon,
  })  : this.showOptionIcon = showOptionIcon ?? false,
        this.showFavoriteIcon = showFavoriteIcon ?? false;

  final Color? containerBGColor;
  final double? containerRadius;
  final double? innerPadding;
  final double? imageSize;
  final String? imageUrl;
  final double? imageRadius;
  final String? cardStatus;
  final double? cardStatusValue;
  final String? subLabel1;
  final Widget? subLabel1Icon;
  final String? subLabel2;
  final Widget? subLabel2Icon;
  final String? subLabel3;
  final Widget? subLabel3Icon;
  final String? subLabel4;
  final Widget? subLabel4Icon;
  final String? label;
  final bool showOptionIcon;
  final bool showFavoriteIcon;

  @override
  State<WorkoutMediumListCardsWidget> createState() =>
      _WorkoutMediumListCardsWidgetState();
}

class _WorkoutMediumListCardsWidgetState
    extends State<WorkoutMediumListCardsWidget> {
  late WorkoutMediumListCardsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WorkoutMediumListCardsModel());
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
        color: valueOrDefault<Color>(
          widget!.containerBGColor,
          Color(0xFFEDEEF0),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          12.0,
        )),
        border: Border.all(
          color: Color(0x4DFFFFFF),
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.innerPadding,
          8.0,
        )),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: valueOrDefault<double>(
                widget!.imageSize,
                84.0,
              ),
              height: valueOrDefault<double>(
                widget!.imageSize,
                84.0,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 8.0,
                    color: Color(0x27000000),
                    offset: Offset(
                      0.0,
                      0.0,
                    ),
                  )
                ],
                borderRadius: BorderRadius.circular(valueOrDefault<double>(
                  widget!.imageRadius,
                  8.0,
                )),
                border: Border.all(
                  color: Colors.white,
                  width: 1.0,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(1.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    valueOrDefault<String>(
                      widget!.imageUrl,
                      'https://picsum.photos/seed/426/600',
                    ),
                    width: valueOrDefault<double>(
                      widget!.imageSize,
                      84.0,
                    ),
                    height: valueOrDefault<double>(
                      widget!.imageSize,
                      84.0,
                    ),
                    fit: BoxFit.cover,
                  ),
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
                      Expanded(
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 12.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                valueOrDefault<String>(
                                  widget!.label,
                                  'Plyo Push-ups',
                                ).maybeHandleOverflow(
                                  maxChars: 18,
                                  replacement: '…',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 8.0, 0.0, 0.0),
                                child: Container(
                                  decoration: BoxDecoration(),
                                  child: Stack(
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: LinearPercentIndicator(
                                              percent: valueOrDefault<double>(
                                                widget!.cardStatusValue,
                                                1.0,
                                              ),
                                              lineHeight: 20.0,
                                              animation: true,
                                              animateFromLastPercent: true,
                                              progressColor:
                                                  FlutterFlowTheme.of(context)
                                                      .badgeGreen,
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .accent4,
                                              barRadius: Radius.circular(50.0),
                                              padding: EdgeInsets.zero,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            16.0, 2.0, 0.0, 0.0),
                                        child: Text(
                                          valueOrDefault<String>(
                                            widget!.cardStatus,
                                            'Excellent',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                package:
                                                    'whitelableapp_components_library_zjscap',
                                                color: Colors.white,
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (widget!.showFavoriteIcon)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 4.0, 0.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              _model.isFavorite = !_model.isFavorite;
                              safeSetState(() {});
                            },
                            child: Icon(
                              Icons.favorite,
                              color: valueOrDefault<Color>(
                                _model.isFavorite
                                    ? FlutterFlowTheme.of(context).progressAvoid
                                    : FlutterFlowTheme.of(context)
                                        .iconTertiaryColor,
                                FlutterFlowTheme.of(context).iconTertiaryColor,
                              ),
                              size: 24.0,
                            ),
                          ),
                        ),
                      if (widget!.showOptionIcon)
                        Icon(
                          Icons.more_vert,
                          color: FlutterFlowTheme.of(context).gray400,
                          size: 24.0,
                        ),
                    ],
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget!.subLabel1 != null &&
                            widget!.subLabel1 != '')
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (widget!.subLabel1Icon != null)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 4.0, 0.0),
                                  child: widget!.subLabel1Icon!,
                                ),
                              Text(
                                valueOrDefault<String>(
                                  widget!.subLabel1,
                                  '30s work',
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
                            ],
                          ),
                        if (widget!.subLabel2 != null &&
                            widget!.subLabel2 != '')
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 0.0, 8.0, 0.0),
                            child: Text(
                              '|',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: Color(0xFFD6D7D8),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                        if (widget!.subLabel2 != null &&
                            widget!.subLabel2 != '')
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (widget!.subLabel2Icon != null)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 4.0, 0.0),
                                  child: widget!.subLabel2Icon!,
                                ),
                              Text(
                                valueOrDefault<String>(
                                  widget!.subLabel2,
                                  '30s rest',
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
                            ],
                          ),
                        if (widget!.subLabel3 != null &&
                            widget!.subLabel3 != '')
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 0.0, 8.0, 0.0),
                            child: Text(
                              '|',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: Color(0xFFD6D7D8),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                        if (widget!.subLabel3 != null &&
                            widget!.subLabel3 != '')
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (widget!.subLabel3Icon != null)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 4.0, 0.0),
                                  child: widget!.subLabel3Icon!,
                                ),
                              Text(
                                valueOrDefault<String>(
                                  widget!.subLabel3,
                                  '30s rest',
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
                            ],
                          ),
                        if (widget!.subLabel4 != null &&
                            widget!.subLabel4 != '')
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 0.0, 8.0, 0.0),
                            child: Text(
                              '|',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: Color(0xFFD6D7D8),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                        if (widget!.subLabel4 != null &&
                            widget!.subLabel4 != '')
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (widget!.subLabel4Icon != null)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 4.0, 0.0),
                                  child: widget!.subLabel4Icon!,
                                ),
                              Text(
                                valueOrDefault<String>(
                                  widget!.subLabel4,
                                  '30s rest',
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
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ].divide(SizedBox(width: 14.0)),
        ),
      ),
    );
  }
}

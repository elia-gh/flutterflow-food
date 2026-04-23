import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'track_dash_dashboard_tile_model.dart';
export 'track_dash_dashboard_tile_model.dart';

class TrackDashDashboardTileWidget extends StatefulWidget {
  const TrackDashDashboardTileWidget({
    super.key,
    this.icon,
    this.title,
    this.height,
    this.width,
    bool? isVisualVisible,
    bool? isWorkoutCounterVisible,
    this.containerBorderColor,
    this.containerColor1,
    this.containerColor2,
    this.buttonBorderColor,
    this.buttonColor1,
    this.buttonColor2,
    this.containerGradientDegrees,
    this.visualIcon,
    this.percentage,
    this.calories,
    bool? showCaloriesCounter,
    this.listLabel1,
    this.listLabel2,
    this.listLabel3,
    this.listBulletColor1,
    this.listBulletColor2,
    this.listBulletColor3,
    bool? showListItem,
  })  : this.isVisualVisible = isVisualVisible ?? false,
        this.isWorkoutCounterVisible = isWorkoutCounterVisible ?? false,
        this.showCaloriesCounter = showCaloriesCounter ?? false,
        this.showListItem = showListItem ?? false;

  final Widget? icon;
  final String? title;
  final double? height;
  final double? width;
  final bool isVisualVisible;
  final bool isWorkoutCounterVisible;
  final Color? containerBorderColor;
  final Color? containerColor1;
  final Color? containerColor2;
  final Color? buttonBorderColor;
  final Color? buttonColor1;
  final Color? buttonColor2;
  final double? containerGradientDegrees;
  final Widget? visualIcon;
  final String? percentage;
  final int? calories;
  final bool showCaloriesCounter;
  final String? listLabel1;
  final String? listLabel2;
  final String? listLabel3;
  final Color? listBulletColor1;
  final Color? listBulletColor2;
  final Color? listBulletColor3;
  final bool showListItem;

  @override
  State<TrackDashDashboardTileWidget> createState() =>
      _TrackDashDashboardTileWidgetState();
}

class _TrackDashDashboardTileWidgetState
    extends State<TrackDashDashboardTileWidget> {
  late TrackDashDashboardTileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TrackDashDashboardTileModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget!.width,
      height: widget!.isVisualVisible || widget!.isWorkoutCounterVisible
          ? 135.0
          : widget!.height,
      constraints: BoxConstraints(
        minHeight: 66.0,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.containerColor1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.containerColor2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(
              computeGradientAlignmentX(valueOrDefault<double>(
                widget!.containerGradientDegrees,
                270.0,
              )),
              computeGradientAlignmentY(valueOrDefault<double>(
                widget!.containerGradientDegrees,
                270.0,
              ))),
          end: AlignmentDirectional(
              -1 *
                  computeGradientAlignmentX(valueOrDefault<double>(
                    widget!.containerGradientDegrees,
                    270.0,
                  )),
              -1 *
                  computeGradientAlignmentY(valueOrDefault<double>(
                    widget!.containerGradientDegrees,
                    270.0,
                  ))),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerBorderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 16.0, 16.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: valueOrDefault<Color>(
                        widget!.buttonBorderColor,
                        FlutterFlowTheme.of(context).strokeSecondary,
                      ),
                      width: 1.0,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Container(
                      width: 24.0,
                      height: 24.0,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 8.0,
                            color: Color(0x26FFFFFF),
                            offset: Offset(
                              -2.0,
                              -2.0,
                            ),
                            spreadRadius: 0.0,
                          )
                        ],
                        gradient: LinearGradient(
                          colors: [
                            valueOrDefault<Color>(
                              widget!.buttonColor1,
                              FlutterFlowTheme.of(context)
                                  .foodBgGradientPopupTop,
                            ),
                            valueOrDefault<Color>(
                              widget!.containerColor2,
                              FlutterFlowTheme.of(context)
                                  .foodBgGradientPopupBottom,
                            )
                          ],
                          stops: [0.0, 1.0],
                          begin: AlignmentDirectional(0.0, -1.0),
                          end: AlignmentDirectional(0, 1.0),
                        ),
                        shape: BoxShape.circle,
                      ),
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: widget!.icon!,
                    ),
                  ),
                ),
                Container(
                  width: 100.0,
                  decoration: BoxDecoration(),
                  alignment: AlignmentDirectional(-1.0, 0.0),
                  child: Text(
                    valueOrDefault<String>(
                      widget!.title,
                      '[title]',
                    ).maybeHandleOverflow(
                      maxChars: 14,
                      replacement: '…',
                    ),
                    textAlign: TextAlign.start,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.montserrat(
                            fontWeight: FontWeight.normal,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
              ].divide(SizedBox(width: 4.0)),
            ),
            Stack(
              children: [
                if (widget!.isVisualVisible)
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                      child: Container(
                        width: 72.0,
                        child: Stack(
                          children: [
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    30.0, 1.0, 0.0, 0.0),
                                child: Container(
                                  width: 42.0,
                                  height: 42.0,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimaryDefault2,
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimaryDefault
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  child: widget!.visualIcon!,
                                ),
                              ),
                            ),
                            Container(
                              width: 44.0,
                              height: 44.0,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: Image.asset(
                                    'packages/whitelableapp_components_library_zjscap/assets/images/symptom_tracker_img.png',
                                  ).image,
                                ),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.57,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                if (widget!.showCaloriesCounter)
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.percentage,
                          '65',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.montserrat(
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              fontSize: 48.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '%',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.montserrat(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  fontSize: 18.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                          Opacity(
                            opacity: 0.6,
                            child: Text(
                              '${functions.formatNumberWithCommas(widget!.calories)} kkcal',
                              maxLines: 1,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ].divide(SizedBox(width: 4.0)),
                  ),
                if (widget!.isWorkoutCounterVisible)
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        '10',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.montserrat(
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              fontSize: 48.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'h',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.montserrat(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  fontSize: 18.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                          Opacity(
                            opacity: 0.6,
                            child: Text(
                              '/15 workouts',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ].divide(SizedBox(width: 4.0)),
                  ),
                if (widget!.showListItem)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                    child: Container(
                      decoration: BoxDecoration(),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                width: 8.0,
                                height: 8.0,
                                decoration: BoxDecoration(
                                  color: valueOrDefault<Color>(
                                    widget!.containerColor1,
                                    FlutterFlowTheme.of(context).green300,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Text(
                                valueOrDefault<String>(
                                  widget!.listLabel1,
                                  'Avocado',
                                ).maybeHandleOverflow(
                                  maxChars: 15,
                                  replacement: '…',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .textSecondary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                width: 8.0,
                                height: 8.0,
                                decoration: BoxDecoration(
                                  color: valueOrDefault<Color>(
                                    widget!.listBulletColor2,
                                    FlutterFlowTheme.of(context).amber300,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Text(
                                valueOrDefault<String>(
                                  widget!.listLabel2,
                                  'Zucchini Noodles with Vegan Kale Pesto',
                                ).maybeHandleOverflow(
                                  maxChars: 15,
                                  replacement: '…',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .textSecondary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                width: 8.0,
                                height: 8.0,
                                decoration: BoxDecoration(
                                  color: valueOrDefault<Color>(
                                    widget!.listBulletColor3,
                                    FlutterFlowTheme.of(context).green300,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Text(
                                valueOrDefault<String>(
                                  widget!.listLabel3,
                                  'Avocado',
                                ).maybeHandleOverflow(
                                  maxChars: 15,
                                  replacement: '…',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .textSecondary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                    ),
                  ),
              ],
            ),
          ].divide(SizedBox(height: 4.0)),
        ),
      ),
    );
  }
}

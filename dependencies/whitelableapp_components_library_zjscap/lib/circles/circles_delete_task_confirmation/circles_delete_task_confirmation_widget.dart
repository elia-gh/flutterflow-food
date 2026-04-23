import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'circles_delete_task_confirmation_model.dart';
export 'circles_delete_task_confirmation_model.dart';

class CirclesDeleteTaskConfirmationWidget extends StatefulWidget {
  const CirclesDeleteTaskConfirmationWidget({super.key});

  @override
  State<CirclesDeleteTaskConfirmationWidget> createState() =>
      _CirclesDeleteTaskConfirmationWidgetState();
}

class _CirclesDeleteTaskConfirmationWidgetState
    extends State<CirclesDeleteTaskConfirmationWidget> {
  late CirclesDeleteTaskConfirmationModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CirclesDeleteTaskConfirmationModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 64.0,
          height: 4.0,
          decoration: BoxDecoration(
            color: Color(0xFF382B25),
            borderRadius: BorderRadius.circular(50.0),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF382B25), Color(0xFF2C251C)],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(0.0, -1.0),
                end: AlignmentDirectional(0, 1.0),
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24.0),
                topRight: Radius.circular(24.0),
              ),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 35.0, 0.0),
                              child: Text(
                                'Select reminder frequency',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .lWPrimaryText,
                                      fontSize: 20.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ),
                          ),
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              Navigator.pop(context);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50.0),
                                border: Border.all(
                                  color: Color(0x19FFFFFF),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(5.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Color(0xFFDF9500),
                                    borderRadius: BorderRadius.circular(50.0),
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          12.0, 4.0, 12.0, 4.0),
                                      child: Text(
                                        'Apply',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lWPrimaryText,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.selectedAction = 'later today';
                          safeSetState(() {});
                        },
                        child: Container(
                          width: double.infinity,
                          height: 48.0,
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
                                FlutterFlowTheme.of(context).lWCardGradient1,
                                FlutterFlowTheme.of(context).lWCardGradient2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(-1.0, -0.87),
                              end: AlignmentDirectional(1.0, 0.87),
                            ),
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(
                              color: _model.selectedAction == 'later today'
                                  ? Color(0x7FDF9500)
                                  : Color(0x05FFFFFF),
                              width: 2.0,
                            ),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 0.0, 0.0),
                              child: Text(
                                'Later today',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .lWPrimaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.selectedAction = 'tomorrow';
                          safeSetState(() {});
                        },
                        child: Container(
                          width: double.infinity,
                          height: 48.0,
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
                                FlutterFlowTheme.of(context).lWCardGradient1,
                                FlutterFlowTheme.of(context).lWCardGradient2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(-1.0, -0.87),
                              end: AlignmentDirectional(1.0, 0.87),
                            ),
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(
                              color: _model.selectedAction == 'tomorrow'
                                  ? Color(0x7FDF9500)
                                  : Color(0x05FFFFFF),
                              width: 2.0,
                            ),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 0.0, 0.0),
                              child: Text(
                                'Tomorrow',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .lWPrimaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.selectedAction = 'in 3 days';
                          safeSetState(() {});
                        },
                        child: Container(
                          width: double.infinity,
                          height: 48.0,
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
                                FlutterFlowTheme.of(context).lWCardGradient1,
                                FlutterFlowTheme.of(context).lWCardGradient2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(-1.0, -0.87),
                              end: AlignmentDirectional(1.0, 0.87),
                            ),
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(
                              color: _model.selectedAction == 'in 3 days'
                                  ? Color(0x7FDF9500)
                                  : Color(0x05FFFFFF),
                              width: 2.0,
                            ),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 0.0, 0.0),
                              child: Text(
                                'In 3 days',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .lWPrimaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.selectedAction = 'next week';
                          safeSetState(() {});
                        },
                        child: Container(
                          width: double.infinity,
                          height: 48.0,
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
                                FlutterFlowTheme.of(context).lWCardGradient1,
                                FlutterFlowTheme.of(context).lWCardGradient2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(-1.0, -0.87),
                              end: AlignmentDirectional(1.0, 0.87),
                            ),
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(
                              color: _model.selectedAction == 'next week'
                                  ? Color(0x7FDF9500)
                                  : Color(0x05FFFFFF),
                              width: 2.0,
                            ),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 0.0, 0.0),
                              child: Text(
                                'Next week',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .lWPrimaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.selectedAction = 'in 2 weeks';
                          safeSetState(() {});
                        },
                        child: Container(
                          width: double.infinity,
                          height: 48.0,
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
                                FlutterFlowTheme.of(context).lWCardGradient1,
                                FlutterFlowTheme.of(context).lWCardGradient2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(-1.0, -0.87),
                              end: AlignmentDirectional(1.0, 0.87),
                            ),
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(
                              color: _model.selectedAction == 'in 2 weeks'
                                  ? Color(0x7FDF9500)
                                  : Color(0x05FFFFFF),
                              width: 2.0,
                            ),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 0.0, 0.0),
                              child: Text(
                                'In 2 weeks',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .lWPrimaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.selectedAction = 'custom date';
                          safeSetState(() {});
                        },
                        child: Container(
                          width: double.infinity,
                          height: 48.0,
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
                                FlutterFlowTheme.of(context).lWCardGradient1,
                                FlutterFlowTheme.of(context).lWCardGradient2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(-1.0, -0.87),
                              end: AlignmentDirectional(1.0, 0.87),
                            ),
                            borderRadius: BorderRadius.circular(16.0),
                            border: Border.all(
                              color: _model.selectedAction == 'custom date'
                                  ? Color(0x7FDF9500)
                                  : Color(0x05FFFFFF),
                              width: 2.0,
                            ),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 0.0, 0.0),
                              child: Text(
                                'Custom date',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .lWPrimaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (_model.selectedAction == 'custom date')
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                        child: Container(
                          height: 300.0,
                          decoration: BoxDecoration(),
                          child: Stack(
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Builder(
                                      builder: (context) {
                                        final monthItem = _model.month.toList();

                                        return Container(
                                          width: double.infinity,
                                          height: 300.0,
                                          child: CarouselSlider.builder(
                                            itemCount: monthItem.length,
                                            itemBuilder:
                                                (context, monthItemIndex, _) {
                                              final monthItemItem =
                                                  monthItem[monthItemIndex];
                                              return Text(
                                                monthItemItem,
                                                textAlign: TextAlign.end,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      fontFamily:
                                                          'SF Pro Display',
                                                      package:
                                                          'whitelableapp_components_library_zjscap',
                                                      color: monthItemIndex ==
                                                              _model
                                                                  .carouselCurrentIndex1
                                                          ? FlutterFlowTheme.of(
                                                                  context)
                                                              .lWPrimaryText
                                                          : Color(0x41FFFFFF),
                                                      fontSize: 24.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              );
                                            },
                                            carouselController:
                                                _model.carouselController1 ??=
                                                    CarouselSliderController(),
                                            options: CarouselOptions(
                                              initialPage: max(0,
                                                  min(0, monthItem.length - 1)),
                                              viewportFraction: 0.1,
                                              disableCenter: true,
                                              enlargeCenterPage: false,
                                              enlargeFactor: 0.0,
                                              enableInfiniteScroll: true,
                                              scrollDirection: Axis.vertical,
                                              autoPlay: false,
                                              onPageChanged: (index, _) async {
                                                _model.carouselCurrentIndex1 =
                                                    index;
                                                _model.selectedMonth = _model
                                                    .month
                                                    .elementAtOrNull(_model
                                                        .carouselCurrentIndex1);
                                                safeSetState(() {});
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  Builder(
                                    builder: (context) {
                                      final dayItem = _model.day.toList();

                                      return Container(
                                        width: 100.0,
                                        height: 300.0,
                                        child: CarouselSlider.builder(
                                          itemCount: dayItem.length,
                                          itemBuilder:
                                              (context, dayItemIndex, _) {
                                            final dayItemItem =
                                                dayItem[dayItemIndex];
                                            return Text(
                                              dayItemItem,
                                              textAlign: TextAlign.center,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color: dayItemIndex ==
                                                                _model
                                                                    .carouselCurrentIndex2
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .lWPrimaryText
                                                            : Color(0x41FFFFFF),
                                                        fontSize: 24.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            );
                                          },
                                          carouselController:
                                              _model.carouselController2 ??=
                                                  CarouselSliderController(),
                                          options: CarouselOptions(
                                            initialPage: max(
                                                0, min(0, dayItem.length - 1)),
                                            viewportFraction: 0.1,
                                            disableCenter: true,
                                            enlargeCenterPage: false,
                                            enlargeFactor: 0.0,
                                            enableInfiniteScroll: true,
                                            scrollDirection: Axis.vertical,
                                            autoPlay: false,
                                            onPageChanged: (index, _) async {
                                              _model.carouselCurrentIndex2 =
                                                  index;
                                              _model.selectedDay = _model.day
                                                  .elementAtOrNull(_model
                                                      .carouselCurrentIndex2);
                                              safeSetState(() {});
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Builder(
                                      builder: (context) {
                                        final yearItem =
                                            _model.year.map((e) => e).toList();

                                        return Container(
                                          width: double.infinity,
                                          height: 300.0,
                                          child: CarouselSlider.builder(
                                            itemCount: yearItem.length,
                                            itemBuilder:
                                                (context, yearItemIndex, _) {
                                              final yearItemItem =
                                                  yearItem[yearItemIndex];
                                              return Text(
                                                yearItemItem,
                                                textAlign: TextAlign.start,
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      fontFamily:
                                                          'SF Pro Display',
                                                      package:
                                                          'whitelableapp_components_library_zjscap',
                                                      color: yearItemIndex ==
                                                              _model
                                                                  .carouselCurrentIndex3
                                                          ? FlutterFlowTheme.of(
                                                                  context)
                                                              .lWPrimaryText
                                                          : Color(0x41FFFFFF),
                                                      fontSize: 24.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              );
                                            },
                                            carouselController:
                                                _model.carouselController3 ??=
                                                    CarouselSliderController(),
                                            options: CarouselOptions(
                                              initialPage: max(0,
                                                  min(0, yearItem.length - 1)),
                                              viewportFraction: 0.1,
                                              disableCenter: true,
                                              enlargeCenterPage: false,
                                              enlargeFactor: 0.0,
                                              enableInfiniteScroll: true,
                                              scrollDirection: Axis.vertical,
                                              autoPlay: false,
                                              onPageChanged: (index, _) async {
                                                _model.carouselCurrentIndex3 =
                                                    index;
                                                _model.selectedYear = _model
                                                    .year
                                                    .elementAtOrNull(_model
                                                        .carouselCurrentIndex3);
                                                safeSetState(() {});
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              Align(
                                alignment: AlignmentDirectional(0.0, 1.0),
                                child: Container(
                                  width: double.infinity,
                                  height: 50.0,
                                  decoration: BoxDecoration(),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(0.0),
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                        sigmaX: 5.0,
                                        sigmaY: 5.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0.0, -1.0),
                                child: Container(
                                  width: double.infinity,
                                  height: 50.0,
                                  decoration: BoxDecoration(),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(0.0),
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                        sigmaX: 5.0,
                                        sigmaY: 5.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                      child: Container(
                        width: double.infinity,
                        height: 48.0,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: Align(
                          alignment: AlignmentDirectional(-1.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 0.0, 0.0, 0.0),
                            child: Text(
                              'Delete Action Permanently',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .lWSecondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

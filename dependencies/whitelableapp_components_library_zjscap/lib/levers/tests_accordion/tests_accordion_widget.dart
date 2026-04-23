import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/levers/accordion_test_item/accordion_test_item_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'tests_accordion_model.dart';
export 'tests_accordion_model.dart';

class TestsAccordionWidget extends StatefulWidget {
  const TestsAccordionWidget({
    super.key,
    this.leverNextTests,
    this.progressValue,
    this.leverCompletedTests,
  });

  final List<dynamic>? leverNextTests;
  final double? progressValue;
  final List<dynamic>? leverCompletedTests;

  @override
  State<TestsAccordionWidget> createState() => _TestsAccordionWidgetState();
}

class _TestsAccordionWidgetState extends State<TestsAccordionWidget> {
  late TestsAccordionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestsAccordionModel());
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
        gradient: LinearGradient(
          colors: [Color(0xFF231A16), Colors.transparent],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
          bottomLeft: Radius.circular(16.0),
          bottomRight: Radius.circular(16.0),
        ),
        border: Border.all(
          color: Color(0x07FFFFFF),
          width: 2.0,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              _model.isOpen = !_model.isOpen;
              safeSetState(() {});
            },
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF3F2B27), Color(0xFF282522)],
                  stops: [0.0, 1.0],
                  begin: AlignmentDirectional(-1.0, 0.0),
                  end: AlignmentDirectional(1.0, 0),
                ),
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(
                  color: Color(0x07FFFFFF),
                  width: 2.0,
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 18.0, 16.0, 16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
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
                              Opacity(
                                opacity: 0.6,
                                child: Text(
                                  'TEST INVENTORY',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.montserrat(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Colors.white,
                                        fontSize: 10.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                              Container(
                                width: 180.0,
                                decoration: BoxDecoration(),
                                child: Text(
                                  'TELOMERES TESTING',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.montserrat(
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Colors.white,
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                        ),
                        Builder(
                          builder: (context) {
                            if (_model.isOpen) {
                              return Opacity(
                                opacity: 0.4,
                                child: Icon(
                                  FFIcons.kcaretUp,
                                  color: Colors.white,
                                  size: 16.0,
                                ),
                              );
                            } else {
                              return Opacity(
                                opacity: 0.4,
                                child: Icon(
                                  FFIcons.kcaretDown,
                                  color: Colors.white,
                                  size: 16.0,
                                ),
                              );
                            }
                          },
                        ),
                      ].divide(SizedBox(width: 10.0)),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  '0',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '2',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  '4',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                      child: LinearPercentIndicator(
                        percent: widget!.progressValue!,
                        lineHeight: 12.0,
                        animation: true,
                        animateFromLastPercent: true,
                        progressColor: Color(0xFFC3A152),
                        backgroundColor: FlutterFlowTheme.of(context).accent4,
                        barRadius: Radius.circular(50.0),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Opacity(
                              opacity: 0.6,
                              child: Text(
                                '2 tests completed',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ),
                            Opacity(
                              opacity: 0.2,
                              child: SizedBox(
                                height: 12.0,
                                child: VerticalDivider(
                                  thickness: 1.0,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Opacity(
                              opacity: 0.6,
                              child: Text(
                                '2 tests remaining',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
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
          ),
          if (_model.isOpen)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'NEXT TESTS',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0x99FFFFFF),
                                    fontSize: 10.0,
                                    letterSpacing: 0.2,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                        Text(
                          widget!.leverNextTests!.length.toString(),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                  ),
                        ),
                      ],
                    ),
                    Builder(
                      builder: (context) {
                        final nextTest = widget!.leverNextTests
                                ?.map((e) => e)
                                .toList()
                                ?.toList() ??
                            [];

                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          primary: false,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: nextTest.length,
                          itemBuilder: (context, nextTestIndex) {
                            final nextTestItem = nextTest[nextTestIndex];
                            return wrapWithModel(
                              model: _model.accordionTestItemModels1.getModel(
                                nextTestIndex.toString(),
                                nextTestIndex,
                              ),
                              updateCallback: () => safeSetState(() {}),
                              child: AccordionTestItemWidget(
                                key: Key(
                                  'Keyxle_${nextTestIndex.toString()}',
                                ),
                                label: getJsonField(
                                  nextTestItem,
                                  r'''$.testTitle''',
                                ).toString(),
                                isCompleted: false,
                                percentageEquivalent: getJsonField(
                                  nextTestItem,
                                  r'''$.percentageEquivalent''',
                                ).toString(),
                                nextTestDate: getJsonField(
                                  nextTestItem,
                                  r'''$.nextTestDate''',
                                ).toString(),
                                retakeDuration: getJsonField(
                                  nextTestItem,
                                  r'''$.retakeDuration''',
                                ).toString(),
                                dateCompleted: getJsonField(
                                  nextTestItem,
                                  r'''$.dateCompleted''',
                                ).toString(),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'COMPLETED TEST RESULTS',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0x9AFFFFFF),
                                    fontSize: 10.0,
                                    letterSpacing: 0.2,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                        Text(
                          'View All >',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFFFFAA3A),
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ],
                    ),
                    Builder(
                      builder: (context) {
                        final completedTest = widget!.leverCompletedTests
                                ?.map((e) => e)
                                .toList()
                                ?.toList() ??
                            [];

                        return ListView.builder(
                          padding: EdgeInsets.zero,
                          primary: false,
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          itemCount: completedTest.length,
                          itemBuilder: (context, completedTestIndex) {
                            final completedTestItem =
                                completedTest[completedTestIndex];
                            return wrapWithModel(
                              model: _model.accordionTestItemModels2.getModel(
                                completedTestIndex.toString(),
                                completedTestIndex,
                              ),
                              updateCallback: () => safeSetState(() {}),
                              child: AccordionTestItemWidget(
                                key: Key(
                                  'Keyewi_${completedTestIndex.toString()}',
                                ),
                                label: getJsonField(
                                  completedTestItem,
                                  r'''$.testTitle''',
                                ).toString(),
                                isCompleted: true,
                                percentageEquivalent: getJsonField(
                                  completedTestItem,
                                  r'''$.percentageEquivalent''',
                                ).toString(),
                                nextTestDate: getJsonField(
                                  completedTestItem,
                                  r'''$.nextTestDate''',
                                ).toString(),
                                retakeDuration: getJsonField(
                                  completedTestItem,
                                  r'''$.retakeDuration''',
                                ).toString(),
                                dateCompleted: getJsonField(
                                  completedTestItem,
                                  r'''$.dateCompleted''',
                                ).toString(),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ].divide(SizedBox(height: 8.0)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

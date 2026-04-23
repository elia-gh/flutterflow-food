import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/graphs/bar_graph/bar_graph_widget.dart';
import '/graphs/line_graph/line_graph_widget.dart';
import '/graphs/pie_chart/pie_chart_widget.dart';
import '/graphs/rating_list_item/rating_list_item_widget.dart';
import '/graphs/star_rating/star_rating_widget.dart';
import '/graphs/stats/stats_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'graph_test_page_model.dart';
export 'graph_test_page_model.dart';

class GraphTestPageWidget extends StatefulWidget {
  const GraphTestPageWidget({super.key});

  static String routeName = 'GraphTestPage';
  static String routePath = '/graphTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<GraphTestPageWidget> createState() => _GraphTestPageWidgetState();
}

class _GraphTestPageWidgetState extends State<GraphTestPageWidget> {
  late GraphTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GraphTestPageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFDDEBFD),
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: true,
          title: Text(
            'Graphs',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: Colors.white,
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                      child: Text(
                        'Line Graph',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),

                  // pass on the screen background as gradientoverlay parameter
                  wrapWithModel(
                    model: _model.lineGraphModel,
                    updateCallback: () => safeSetState(() {}),
                    child: LineGraphWidget(
                      graphColor: Color(0xFF2FA9FF),
                      graphFillColor: Color(0x332FA9FF),
                      xAxisValues: _model.sampleXAxisValue,
                      yAxisValues: _model.sampleYAxisValue,
                      xAxisLabels: _model.weekString,
                      yAxisLabels: _model.sampleYAxisLabels,
                      gradientOverlay: Color(0xFFDDEBFD),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
                      child: Text(
                        'Bar Graph',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.barGraphModel,
                    updateCallback: () => safeSetState(() {}),
                    child: BarGraphWidget(
                      graphColor1: Color(0xFF2FA9FF),
                      graphFillColor: FlutterFlowTheme.of(context).primary,
                      xAxisValues: _model.sampleXAxisValue,
                      yAxisValues: _model.sampleYAxisValue,
                      xAxisLabels: _model.weekString,
                      yAxisLabels: _model.sampleYAxisLabels,
                      graphColor2: Color(0xFF0D2155),
                      graphColor3: Color(0xFF8353BE),
                      yAxisValues2: _model.sampleYAxisValue2,
                      yAxisValues3: _model.sampleYAxisValue3,
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
                      child: Text(
                        'Pie Graph',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.pieChartModel,
                    updateCallback: () => safeSetState(() {}),
                    child: PieChartWidget(
                      color1: Color(0xFF2FA9FF),
                      color2: Color(0xFF0D2155),
                      color3: Color(0xFF8353BE),
                      pieCharValues: _model.samplePieChatValue,
                      donutHoleRadius: 50.0,
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
                      child: Text(
                        'Stats',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.statsModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: StatsWidget(
                      containerRadius: 16.0,
                      containerGradientColor1: Color(0x80FFFFFF),
                      containerGradientColor2: Color(0x00FFFFFF),
                      valueFontSize: 32.0,
                      labelFontSize: 14.0,
                      column1Value: '6',
                      column2Value: '25',
                      column3Value: '4',
                      colum1Label: 'Ingredients',
                      colum2Label: 'Minutes',
                      colum3Label: 'Servings',
                      showColumn1Buttons: true,
                      containerHeight: 100.0,
                      column1AddAction: () async {},
                      column1SubtractAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.statsModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: StatsWidget(
                      containerRadius: 16.0,
                      containerGradientColor1: Color(0x80FFFFFF),
                      containerGradientColor2: Color(0x00FFFFFF),
                      valueFontSize: 32.0,
                      labelFontSize: 14.0,
                      column1Value: '6',
                      column2Value: '25',
                      column3Value: '4',
                      colum1Label: 'Ingredients',
                      colum2Label: 'Minutes',
                      colum3Label: 'Servings',
                      showColumn1Buttons: false,
                      containerHeight: 100.0,
                      column1AddAction: () async {},
                      column1SubtractAction: () async {},
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
                      child: Text(
                        'Stars / Rating List item',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.ratingListItemModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: RatingListItemWidget(
                      ratingValue: 3.0,
                      itemCount: 5,
                      activeColor: FlutterFlowTheme.of(context).buttonPrimary1,
                      inactiveColor: Colors.white,
                      iconSize: 24.0,
                      ratingTextValue: 'Organic, Fresh Squeezed, Homemade',
                      fontSize: 14.0,
                    ),
                  ),
                  wrapWithModel(
                    model: _model.ratingListItemModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: RatingListItemWidget(
                      ratingValue: 5.0,
                      itemCount: 5,
                      activeColor: FlutterFlowTheme.of(context).tertiary,
                      inactiveColor: Colors.white,
                      iconSize: 24.0,
                      ratingTextValue: 'Organic, Fresh Squeezed, Homemade',
                      fontSize: 32.0,
                    ),
                  ),
                  wrapWithModel(
                    model: _model.starRatingModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: StarRatingWidget(
                      itemsCount: 5,
                      iconSize: 24.0,
                      activeColor: FlutterFlowTheme.of(context).colorsBlue,
                      inactiveColor: Colors.white,
                      initialRating: 3.0,
                    ),
                  ),
                  wrapWithModel(
                    model: _model.starRatingModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: StarRatingWidget(
                      itemsCount: 5,
                      iconSize: 32.0,
                      activeColor: FlutterFlowTheme.of(context).secondary,
                      inactiveColor: Colors.white,
                      initialRating: 3.0,
                    ),
                  ),
                ]
                    .divide(SizedBox(height: 12.0))
                    .addToStart(SizedBox(height: 20.0))
                    .addToEnd(SizedBox(height: 50.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

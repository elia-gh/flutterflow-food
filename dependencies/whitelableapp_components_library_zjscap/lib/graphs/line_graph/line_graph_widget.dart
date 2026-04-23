import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:styled_divider/styled_divider.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'line_graph_model.dart';
export 'line_graph_model.dart';

class LineGraphWidget extends StatefulWidget {
  const LineGraphWidget({
    super.key,
    required this.graphColor,
    required this.graphFillColor,
    required this.xAxisValues,
    required this.yAxisValues,
    required this.xAxisLabels,
    required this.yAxisLabels,
    required this.gradientOverlay,
  });

  final Color? graphColor;
  final Color? graphFillColor;
  final List<double>? xAxisValues;
  final List<double>? yAxisValues;
  final List<String>? xAxisLabels;
  final List<String>? yAxisLabels;
  final Color? gradientOverlay;

  @override
  State<LineGraphWidget> createState() => _LineGraphWidgetState();
}

class _LineGraphWidgetState extends State<LineGraphWidget> {
  late LineGraphModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LineGraphModel());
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
      height: 200.0,
      decoration: BoxDecoration(),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Builder(
                        builder: (context) {
                          final horizontalDashLines =
                              widget!.yAxisLabels!.toList();

                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(horizontalDashLines.length,
                                (horizontalDashLinesIndex) {
                              final horizontalDashLinesItem =
                                  horizontalDashLines[horizontalDashLinesIndex];
                              return StyledDivider(
                                thickness: 2.0,
                                color: FlutterFlowTheme.of(context)
                                    .iconTertiaryColor,
                                lineStyle: DividerLineStyle.dashed,
                              );
                            }),
                          );
                        },
                      ),
                      Align(
                        alignment: AlignmentDirectional(0.0, 1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 7.0),
                          child: Container(
                            width: double.infinity,
                            height: 1.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: 180.0,
                        child: FlutterFlowLineChart(
                          data: [
                            FFLineChartData(
                              xData: widget!.xAxisValues!,
                              yData: widget!.yAxisValues!,
                              settings: LineChartBarData(
                                color: widget!.graphColor,
                                barWidth: 2.0,
                                isCurved: true,
                                preventCurveOverShooting: true,
                                dotData: FlDotData(show: false),
                                belowBarData: BarAreaData(
                                  show: true,
                                  color: widget!.graphFillColor,
                                ),
                              ),
                            )
                          ],
                          chartStylingInfo: ChartStylingInfo(
                            backgroundColor: Colors.transparent,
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
                      Align(
                        alignment: AlignmentDirectional(0.0, 1.0),
                        child: Container(
                          width: double.infinity,
                          height: 100.0,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0x00FFFFFF),
                                valueOrDefault<Color>(
                                  widget!.gradientOverlay,
                                  FlutterFlowTheme.of(context).barBg,
                                )
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Builder(
                  builder: (context) {
                    final labelXAxis = widget!.xAxisLabels!.toList();

                    return Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:
                          List.generate(labelXAxis.length, (labelXAxisIndex) {
                        final labelXAxisItem = labelXAxis[labelXAxisIndex];
                        return Text(
                          labelXAxisItem.maybeHandleOverflow(
                            maxChars: 3,
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: FlutterFlowTheme.of(context).textPrimary,
                                letterSpacing: 0.0,
                              ),
                        );
                      }),
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
            child: Builder(
              builder: (context) {
                final labelYAxis = widget!.yAxisLabels!.toList();

                return Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(labelYAxis.length, (labelYAxisIndex) {
                    final labelYAxisItem = labelYAxis[labelYAxisIndex];
                    return Text(
                      labelYAxisItem,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textPrimary,
                            letterSpacing: 0.0,
                          ),
                    );
                  }),
                );
              },
            ),
          ),
        ].divide(SizedBox(width: 8.0)),
      ),
    );
  }
}

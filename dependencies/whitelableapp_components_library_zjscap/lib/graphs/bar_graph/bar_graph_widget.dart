import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:styled_divider/styled_divider.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'bar_graph_model.dart';
export 'bar_graph_model.dart';

class BarGraphWidget extends StatefulWidget {
  const BarGraphWidget({
    super.key,
    required this.graphColor1,
    required this.graphFillColor,
    required this.xAxisValues,
    required this.yAxisValues,
    required this.xAxisLabels,
    required this.yAxisLabels,
    required this.graphColor2,
    required this.graphColor3,
    required this.yAxisValues2,
    required this.yAxisValues3,
  });

  final Color? graphColor1;
  final Color? graphFillColor;
  final List<double>? xAxisValues;
  final List<double>? yAxisValues;
  final List<String>? xAxisLabels;
  final List<String>? yAxisLabels;
  final Color? graphColor2;
  final Color? graphColor3;
  final List<double>? yAxisValues2;
  final List<double>? yAxisValues3;

  @override
  State<BarGraphWidget> createState() => _BarGraphWidgetState();
}

class _BarGraphWidgetState extends State<BarGraphWidget> {
  late BarGraphModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BarGraphModel());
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
                              0.0, 0.0, 0.0, 7.5),
                          child: Container(
                            width: double.infinity,
                            height: 2.0,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                          ),
                        ),
                      ),
                      Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 180.0,
                            child: FlutterFlowBarChart(
                              barData: [
                                FFBarChartData(
                                  yData: widget!.yAxisValues3!,
                                  color: valueOrDefault<Color>(
                                    widget!.graphColor3,
                                    Color(0xFF8353BE),
                                  ),
                                )
                              ],
                              xLabels: widget!.xAxisValues!
                                  .map((e) => e.toString())
                                  .toList(),
                              barWidth: 16.0,
                              barBorderRadius: BorderRadius.circular(8.0),
                              groupSpace: 8.0,
                              alignment: BarChartAlignment.spaceAround,
                              chartStylingInfo: ChartStylingInfo(
                                backgroundColor: Colors.transparent,
                                showBorder: false,
                              ),
                              axisBounds: AxisBounds(
                                maxY: 100.0,
                              ),
                              xAxisLabelInfo: AxisLabelInfo(
                                reservedSize: 28.0,
                              ),
                              yAxisLabelInfo: AxisLabelInfo(
                                reservedSize: 42.0,
                              ),
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            height: 180.0,
                            child: FlutterFlowBarChart(
                              barData: [
                                FFBarChartData(
                                  yData: widget!.yAxisValues2!,
                                  color: valueOrDefault<Color>(
                                    widget!.graphColor2,
                                    Color(0xFF0D2155),
                                  ),
                                )
                              ],
                              xLabels: widget!.xAxisValues!
                                  .map((e) => e.toString())
                                  .toList(),
                              barWidth: 16.0,
                              barBorderRadius: BorderRadius.circular(8.0),
                              groupSpace: 8.0,
                              alignment: BarChartAlignment.spaceAround,
                              chartStylingInfo: ChartStylingInfo(
                                backgroundColor: Colors.transparent,
                                showBorder: false,
                              ),
                              axisBounds: AxisBounds(
                                maxY: 100.0,
                              ),
                              xAxisLabelInfo: AxisLabelInfo(
                                reservedSize: 28.0,
                              ),
                              yAxisLabelInfo: AxisLabelInfo(
                                reservedSize: 42.0,
                              ),
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            height: 180.0,
                            child: FlutterFlowBarChart(
                              barData: [
                                FFBarChartData(
                                  yData: widget!.yAxisValues!,
                                  color: valueOrDefault<Color>(
                                    widget!.graphColor1,
                                    Color(0xFF2FA9FF),
                                  ),
                                )
                              ],
                              xLabels: widget!.xAxisValues!
                                  .map((e) => e.toString())
                                  .toList(),
                              barWidth: 16.0,
                              barBorderRadius: BorderRadius.circular(8.0),
                              groupSpace: 8.0,
                              alignment: BarChartAlignment.spaceAround,
                              chartStylingInfo: ChartStylingInfo(
                                enableTooltip: true,
                                tooltipBackgroundColor:
                                    FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                backgroundColor: Colors.transparent,
                                showBorder: false,
                              ),
                              axisBounds: AxisBounds(
                                maxY: 100.0,
                              ),
                              xAxisLabelInfo: AxisLabelInfo(
                                reservedSize: 28.0,
                              ),
                              yAxisLabelInfo: AxisLabelInfo(
                                reservedSize: 42.0,
                              ),
                            ),
                          ),
                        ],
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
                          labelXAxisItem,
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

import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pie_chart_model.dart';
export 'pie_chart_model.dart';

class PieChartWidget extends StatefulWidget {
  const PieChartWidget({
    super.key,
    this.pieCharValues,
    this.color1,
    this.color2,
    this.color3,
    required this.donutHoleRadius,
  });

  final List<double>? pieCharValues;
  final Color? color1;
  final Color? color2;
  final Color? color3;
  final double? donutHoleRadius;

  @override
  State<PieChartWidget> createState() => _PieChartWidgetState();
}

class _PieChartWidgetState extends State<PieChartWidget> {
  late PieChartModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PieChartModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chartPieChartColorsList = [
      valueOrDefault<Color>(
        widget!.color1,
        Color(0xFF6CC2FF),
      ),
      valueOrDefault<Color>(
        widget!.color2,
        Color(0xFF0D2155),
      ),
      valueOrDefault<Color>(
        widget!.color3,
        Color(0xFF8353BE),
      )
    ];
    return Container(
      width: 200.0,
      height: 200.0,
      child: FlutterFlowPieChart(
        data: FFPieChartData(
          values: widget!.pieCharValues!,
          colors: chartPieChartColorsList,
          radius: [30.0],
        ),
        donutHoleRadius: valueOrDefault<double>(
          widget!.donutHoleRadius,
          50.0,
        ),
        donutHoleColor: Colors.transparent,
        sectionLabelStyle: FlutterFlowTheme.of(context).headlineSmall.override(
              fontFamily: 'SF Pro Display',
              package: 'whitelableapp_components_library_zjscap',
              letterSpacing: 0.0,
            ),
      ),
    );
  }
}

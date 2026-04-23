import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'horizontal_tooltip_legend_stats_model.dart';
export 'horizontal_tooltip_legend_stats_model.dart';

class HorizontalTooltipLegendStatsWidget extends StatefulWidget {
  const HorizontalTooltipLegendStatsWidget({
    super.key,
    this.type,
  });

  final String? type;

  @override
  State<HorizontalTooltipLegendStatsWidget> createState() =>
      _HorizontalTooltipLegendStatsWidgetState();
}

class _HorizontalTooltipLegendStatsWidgetState
    extends State<HorizontalTooltipLegendStatsWidget> {
  late HorizontalTooltipLegendStatsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HorizontalTooltipLegendStatsModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      elevation: 1.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100.0),
      ),
      child: Container(
        width: double.infinity,
        height: 6.0,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              () {
                if (widget!.type == 'Carbs') {
                  return FlutterFlowTheme.of(context).graphsPurple0;
                } else if (widget!.type == 'Fats') {
                  return FlutterFlowTheme.of(context).graphBlueLinearGradient0;
                } else if (widget!.type == 'Protein') {
                  return FlutterFlowTheme.of(context).graphDarkBlue0;
                } else if (widget!.type == 'Calories') {
                  return FlutterFlowTheme.of(context).graphGreenLinear700;
                } else {
                  return FlutterFlowTheme.of(context).graphsEmptyState100;
                }
              }(),
              () {
                if (widget!.type == 'Carbs') {
                  return FlutterFlowTheme.of(context).graphsPurple0;
                } else if (widget!.type == 'Fats') {
                  return FlutterFlowTheme.of(context).graphBlueLinearGradient0;
                } else if (widget!.type == 'Protein') {
                  return FlutterFlowTheme.of(context).graphDarkBlue100;
                } else if (widget!.type == 'Calories') {
                  return FlutterFlowTheme.of(context).graphGreenLinear700;
                } else {
                  return FlutterFlowTheme.of(context).graphsEmptyState100;
                }
              }(),
              () {
                if (widget!.type == 'Carbs') {
                  return FlutterFlowTheme.of(context).graphsPurple100;
                } else if (widget!.type == 'Fats') {
                  return FlutterFlowTheme.of(context)
                      .graphBlueLinearGradient100;
                } else if (widget!.type == 'Calories') {
                  return FlutterFlowTheme.of(context).graphGreenLinear700;
                } else if (widget!.type == 'Protein') {
                  return FlutterFlowTheme.of(context).graphDarkBlue0;
                } else {
                  return FlutterFlowTheme.of(context).graphsEmptyState100;
                }
              }()
            ],
            stops: [0.0, 0.6, 1.0],
            begin: AlignmentDirectional(1.0, -1.0),
            end: AlignmentDirectional(-1.0, 1.0),
          ),
          borderRadius: BorderRadius.circular(100.0),
        ),
      ),
    );
  }
}

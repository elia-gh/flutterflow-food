import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/tooltips/horizontal_tooltip_legend_indicator/horizontal_tooltip_legend_indicator_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'horizontal_tooltip_legend_item_model.dart';
export 'horizontal_tooltip_legend_item_model.dart';

class HorizontalTooltipLegendItemWidget extends StatefulWidget {
  const HorizontalTooltipLegendItemWidget({
    super.key,
    this.type,
    this.data,
  });

  final String? type;
  final String? data;

  @override
  State<HorizontalTooltipLegendItemWidget> createState() =>
      _HorizontalTooltipLegendItemWidgetState();
}

class _HorizontalTooltipLegendItemWidgetState
    extends State<HorizontalTooltipLegendItemWidget> {
  late HorizontalTooltipLegendItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HorizontalTooltipLegendItemModel());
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          valueOrDefault<String>(
            widget!.type,
            'Carbs',
          ),
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'SF Pro Display',
                package: 'whitelableapp_components_library_zjscap',
                color: FlutterFlowTheme.of(context).textSecondary,
                letterSpacing: 0.0,
                fontWeight: FontWeight.normal,
                lineHeight: 2.0,
              ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
          child: wrapWithModel(
            model: _model.horizontalTooltipLegendIndicatorModel,
            updateCallback: () => safeSetState(() {}),
            child: HorizontalTooltipLegendIndicatorWidget(),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
          child: Text(
            valueOrDefault<String>(
              widget!.data,
              '0 g',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: FlutterFlowTheme.of(context).textSecondary,
                  fontSize: 16.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ],
    );
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tooltip_legend_item_model.dart';
export 'tooltip_legend_item_model.dart';

class TooltipLegendItemWidget extends StatefulWidget {
  const TooltipLegendItemWidget({
    super.key,
    this.percentage,
    this.type,
  });

  final String? percentage;
  final String? type;

  @override
  State<TooltipLegendItemWidget> createState() =>
      _TooltipLegendItemWidgetState();
}

class _TooltipLegendItemWidgetState extends State<TooltipLegendItemWidget> {
  late TooltipLegendItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TooltipLegendItemModel());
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
            widget!.percentage,
            '40%',
          ),
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'SF Pro Display',
                package: 'whitelableapp_components_library_zjscap',
                color: FlutterFlowTheme.of(context).textPrimary,
                fontSize: 16.0,
                letterSpacing: 0.0,
                fontWeight: FontWeight.w500,
              ),
        ),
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
              ),
        ),
      ],
    );
  }
}

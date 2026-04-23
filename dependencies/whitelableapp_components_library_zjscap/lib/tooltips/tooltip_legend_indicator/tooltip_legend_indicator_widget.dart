import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tooltip_legend_indicator_model.dart';
export 'tooltip_legend_indicator_model.dart';

class TooltipLegendIndicatorWidget extends StatefulWidget {
  const TooltipLegendIndicatorWidget({
    super.key,
    this.type,
    this.tooltipColor1,
    this.tooltipColor2,
    this.tooltipColor3,
    this.width,
    this.height,
  });

  final String? type;
  final Color? tooltipColor1;
  final Color? tooltipColor2;
  final Color? tooltipColor3;
  final double? width;
  final double? height;

  @override
  State<TooltipLegendIndicatorWidget> createState() =>
      _TooltipLegendIndicatorWidgetState();
}

class _TooltipLegendIndicatorWidgetState
    extends State<TooltipLegendIndicatorWidget> {
  late TooltipLegendIndicatorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TooltipLegendIndicatorModel());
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
        width: valueOrDefault<double>(
          widget!.width,
          6.0,
        ),
        height: valueOrDefault<double>(
          widget!.height,
          42.0,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              valueOrDefault<Color>(
                widget!.tooltipColor3,
                Color(0xFFD7C9E9),
              ),
              valueOrDefault<Color>(
                widget!.tooltipColor2,
                Color(0xFF8353BE),
              ),
              valueOrDefault<Color>(
                widget!.tooltipColor1,
                Color(0xFF551F97),
              )
            ],
            stops: [0.0, 0.6, 1.0],
            begin: AlignmentDirectional(0.0, -1.0),
            end: AlignmentDirectional(0, 1.0),
          ),
          borderRadius: BorderRadius.circular(100.0),
        ),
      ),
    );
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'horizontal_tooltip_legend_indicator_model.dart';
export 'horizontal_tooltip_legend_indicator_model.dart';

class HorizontalTooltipLegendIndicatorWidget extends StatefulWidget {
  const HorizontalTooltipLegendIndicatorWidget({
    super.key,
    this.type,
  });

  final String? type;

  @override
  State<HorizontalTooltipLegendIndicatorWidget> createState() =>
      _HorizontalTooltipLegendIndicatorWidgetState();
}

class _HorizontalTooltipLegendIndicatorWidgetState
    extends State<HorizontalTooltipLegendIndicatorWidget> {
  late HorizontalTooltipLegendIndicatorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => HorizontalTooltipLegendIndicatorModel());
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
        width: 50.0,
        height: 6.0,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              () {
                if (widget!.type == 'Carbs') {
                  return Color(0xFF8AC4ED);
                } else if (widget!.type == 'Fats') {
                  return Color(0xFFD7C9E9);
                } else {
                  return Color(0xFF5C698C);
                }
              }(),
              () {
                if (widget!.type == 'Carbs') {
                  return Color(0xFF2FA9FF);
                } else if (widget!.type == 'Fats') {
                  return Color(0xFF8353BE);
                } else {
                  return Color(0xFF2C3E6B);
                }
              }(),
              () {
                if (widget!.type == 'Carbs') {
                  return Color(0xFF005C9C);
                } else if (widget!.type == 'Fats') {
                  return Color(0xFF551F97);
                } else {
                  return Color(0xFF0D2155);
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

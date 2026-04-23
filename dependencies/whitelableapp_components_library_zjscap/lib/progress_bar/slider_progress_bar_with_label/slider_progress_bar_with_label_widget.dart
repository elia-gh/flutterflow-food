import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/slider_progress_bar/slider_progress_bar_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'slider_progress_bar_with_label_model.dart';
export 'slider_progress_bar_with_label_model.dart';

class SliderProgressBarWithLabelWidget extends StatefulWidget {
  const SliderProgressBarWithLabelWidget({
    super.key,
    this.initialValue,
    this.minValue,
    this.maxValue,
    this.activeColor,
    this.inactiveColor,
    this.leftLabel,
    this.leftLabelFontSize,
    this.leftLabelFontColor,
    this.rightLabel,
    this.rightLabelFontSize,
    this.rightLabelFontColor,
  });

  final double? initialValue;
  final double? minValue;
  final double? maxValue;
  final Color? activeColor;
  final Color? inactiveColor;
  final String? leftLabel;
  final double? leftLabelFontSize;
  final Color? leftLabelFontColor;
  final String? rightLabel;
  final double? rightLabelFontSize;
  final Color? rightLabelFontColor;

  @override
  State<SliderProgressBarWithLabelWidget> createState() =>
      _SliderProgressBarWithLabelWidgetState();
}

class _SliderProgressBarWithLabelWidgetState
    extends State<SliderProgressBarWithLabelWidget> {
  late SliderProgressBarWithLabelModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SliderProgressBarWithLabelModel());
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
      children: [
        wrapWithModel(
          model: _model.sliderProgressBarModel,
          updateCallback: () => safeSetState(() {}),
          child: SliderProgressBarWidget(
            initialValue: widget!.initialValue,
            minimumValue: widget!.minValue,
            maximumValue: widget!.maxValue,
            activeColor: widget!.activeColor,
            inactiveColor: widget!.inactiveColor,
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                valueOrDefault<String>(
                  widget!.leftLabel,
                  'label',
                ),
                textAlign: TextAlign.start,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: widget!.leftLabelFontColor,
                      fontSize: widget!.leftLabelFontSize,
                      letterSpacing: 0.0,
                    ),
              ),
              Text(
                valueOrDefault<String>(
                  widget!.rightLabel,
                  'label',
                ),
                textAlign: TextAlign.end,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: widget!.rightLabelFontColor,
                      fontSize: widget!.rightLabelFontSize,
                      letterSpacing: 0.0,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

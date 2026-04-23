import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'slider_progress_bar_model.dart';
export 'slider_progress_bar_model.dart';

class SliderProgressBarWidget extends StatefulWidget {
  const SliderProgressBarWidget({
    super.key,
    this.initialValue,
    this.minimumValue,
    this.maximumValue,
    this.activeColor,
    this.inactiveColor,
    this.numDivisions,
  });

  final double? initialValue;
  final double? minimumValue;
  final double? maximumValue;
  final Color? activeColor;
  final Color? inactiveColor;
  final int? numDivisions;

  @override
  State<SliderProgressBarWidget> createState() =>
      _SliderProgressBarWidgetState();
}

class _SliderProgressBarWidgetState extends State<SliderProgressBarWidget> {
  late SliderProgressBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SliderProgressBarModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Slider.adaptive(
          activeColor: widget!.activeColor,
          inactiveColor: widget!.inactiveColor,
          min: valueOrDefault<double>(
            widget!.minimumValue,
            0.0,
          ),
          max: valueOrDefault<double>(
            widget!.maximumValue,
            10.0,
          ),
          value: _model.sliderValue ??= valueOrDefault<double>(
            widget!.initialValue,
            0.0,
          ),
          onChanged: (newValue) {
            newValue = double.parse(newValue.toStringAsFixed(2));
            safeSetState(() => _model.sliderValue = newValue);
          },
        ),
      ],
    );
  }
}

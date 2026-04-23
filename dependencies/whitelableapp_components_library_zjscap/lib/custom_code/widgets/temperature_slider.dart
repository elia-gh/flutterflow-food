// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:ui' as ui;
//import '/flutter_flow/custom_icons.dart';

class TemperatureSlider extends StatefulWidget {
  const TemperatureSlider({
    super.key,
    this.width,
    this.height,
    required this.initialValue,
    this.onChanged,
    required this.minTemperature,
    required this.maxTemperature,
  });

  final double? width;
  final double? height;
  final double initialValue;
  final Future Function(double onChangedValue)? onChanged;
  final double minTemperature;
  final double maxTemperature;

  @override
  State<TemperatureSlider> createState() => _TemperatureSliderState();
}

class _TemperatureSliderState extends State<TemperatureSlider> {
  late double _sliderValue; // This is a normalized 0-1 value

  @override
  void initState() {
    super.initState();
    _sliderValue = _normalize(widget.initialValue);
  }

  double _normalize(double temperature) {
    // Handle division by zero if min and max are the same
    final range = widget.maxTemperature - widget.minTemperature;
    if (range == 0) return 0.0;
    return (temperature - widget.minTemperature) / range;
  }

  double _denormalize(double value) {
    return widget.minTemperature +
        value * (widget.maxTemperature - widget.minTemperature);
  }

  @override
  Widget build(BuildContext context) {
    final min = widget.minTemperature;
    final max = widget.maxTemperature;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 12.0,
            inactiveTrackColor: const Color(0xFFE0E7F0),
            // Active color is now handled by the gradient in _FullWidthTrackShape
            activeTrackColor: Colors.transparent,
            thumbColor: Colors.white,
            overlayColor: const Color(0xFF175BCC).withAlpha(32),
            thumbShape: CustomThumbShape(),
            trackShape: _FullWidthTrackShape(),
          ),
          child: Slider(
            value: _sliderValue,
            min: 0.0,
            max: 1.0,
            onChanged: (value) async {
              setState(() => _sliderValue = value);
              if (widget.onChanged != null) {
                final temp =
                    double.parse(_denormalize(value).toStringAsFixed(2));
                await widget.onChanged!(temp);
              }
            },
          ),
        ),
        const SizedBox(height: 4), // Space between slider and ticks
        // Ticks and Labels Row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: _buildTicks(min, max),
        ),
      ],
    );
  }

  /// Builds the combined tick marks and labels.
  Widget _buildTicks(double min, double max) {
    const majorTickStep = 0.5;
    const minorTicksPerMajor = 4; // 4 minor ticks between major ones
    const totalDivisionsInMajorStep = minorTicksPerMajor + 1;
    final minorTickStep = majorTickStep / totalDivisionsInMajorStep;

    if (max <= min) return const SizedBox.shrink();

    final tickCount = ((max - min) / minorTickStep).round();
    final List<Widget> tickWidgets = [];

    for (int i = 0; i <= tickCount; i++) {
      final value = min + i * minorTickStep;
      final isMajorTick = (i % totalDivisionsInMajorStep == 0);

      tickWidgets.add(
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Tick Line
              Container(
                width: 1.5,
                height: isMajorTick ? 10.0 : 5.0,
                color: const Color(0xFFC5D1E0),
              ),
              const SizedBox(height: 6.0),
              // Tick Label
              Opacity(
                opacity: isMajorTick ? 1.0 : 0.0,
                child: Text(
                  value.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6C85A4),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: tickWidgets,
    );
  }
}

class _FullWidthTrackShape extends SliderTrackShape {
  const _FullWidthTrackShape();

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 2;
    final trackLeft = offset.dx;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    bool isEnabled = false,
    bool isDiscrete = false,
    required ui.TextDirection textDirection,
    Offset? secondaryOffset,
  }) {
    final Rect trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );

    // Define the gradient for the active track
    final Gradient gradient = LinearGradient(
      colors: [const Color(0xFF87C5FF), const Color(0xFF175BCC)],
    );

    final Paint activePaint = Paint()
      ..shader = gradient.createShader(trackRect);
    final Paint inactivePaint = Paint()
      ..color = sliderTheme.inactiveTrackColor!;
    final Radius trackRadius = Radius.circular(trackRect.height / 2);

    context.canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTRB(
            trackRect.left, trackRect.top, thumbCenter.dx, trackRect.bottom),
        topLeft: trackRadius,
        bottomLeft: trackRadius,
      ),
      activePaint,
    );

    context.canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTRB(
            thumbCenter.dx, trackRect.top, trackRect.right, trackRect.bottom),
        topRight: trackRadius,
        bottomRight: trackRadius,
      ),
      inactivePaint,
    );
  }
}

class CustomThumbShape extends SliderComponentShape {
  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => const Size(40, 40);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    TextPainter? labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    ui.TextDirection? textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final Canvas canvas = context.canvas;
    final radius = getPreferredSize(true, isDiscrete).width / 2;

    final overlayPaint = Paint()
      ..color = sliderTheme.overlayColor ?? Colors.transparent
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, overlayPaint);

    final thumbPaint = Paint()
      ..color = sliderTheme.thumbColor ?? Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius - 4, thumbPaint);

    final borderPaint = Paint()
      ..color = const Color(0xFF6C85A4) // Match end of gradient
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(center, radius - 4, borderPaint);

    final textPainter = TextPainter(
      text: const TextSpan(
        text: '⟷\uFE0E',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF6C85A4),
          fontFamily: 'Inter',
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: textDirection ?? ui.TextDirection.ltr,
    )..layout();

    final offset = Offset(
      center.dx - textPainter.width / 2,
      center.dy - textPainter.height / 2,
    );

    textPainter.paint(canvas, offset);
  }
}

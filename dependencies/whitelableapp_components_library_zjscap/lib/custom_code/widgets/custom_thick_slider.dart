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

class CustomThickSlider extends StatefulWidget {
  const CustomThickSlider({
    super.key,
    this.width,
    this.height,
    required this.leftLabel,
    required this.rightLabel,
    required this.initialValue,
    required this.minValue,
    required this.maxValue,
    this.onChanged,
    required this.sliderColor,
    required this.labelColor,
  });

  final double? width;
  final double? height;
  final String leftLabel;
  final String rightLabel;
  final double initialValue;
  final double minValue;
  final double maxValue;
  final Future Function(double valueChanged)? onChanged;
  final Color sliderColor;
  final Color labelColor;

  @override
  State<CustomThickSlider> createState() => _CustomThickSliderState();
}

class _CustomThickSliderState extends State<CustomThickSlider> {
  late double _sliderValue;

  @override
  void initState() {
    super.initState();
    // Ensure initial value is valid
    _sliderValue = widget.initialValue.clamp(widget.minValue, widget.maxValue);
  }

  @override
  void didUpdateWidget(covariant CustomThickSlider oldWidget) {
    super.didUpdateWidget(oldWidget);

    // If min, max, or initialValue change, resync safely
    if (oldWidget.initialValue != widget.initialValue ||
        oldWidget.minValue != widget.minValue ||
        oldWidget.maxValue != widget.maxValue) {
      setState(() {
        _sliderValue =
            widget.initialValue.clamp(widget.minValue, widget.maxValue);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final safeMin = widget.minValue;
    final safeMax = widget.maxValue;
    final safeValue = _sliderValue.clamp(safeMin, safeMax).toDouble();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 12.0,
            inactiveTrackColor: Theme.of(context).brightness == Brightness.light
                ? const Color(0xFFDFE2E7)
                : const Color(0x1AFFFFFF),
            activeTrackColor: Colors.transparent,
            thumbColor: Colors.white,
            overlayColor: const Color(0xFF175BCC).withAlpha(32),
            thumbShape: CustomThumbShape(),
            trackShape: _FullWidthTrackShape(activeColor: widget.sliderColor),
          ),
          child: Slider(
            value: _sliderValue,
            min: 1.0,
            max: 5.0,
            // ✅ No divisions → continuous
            onChanged: (value) {
              setState(() {
                _sliderValue = value; // updates smoothly
              });
              widget.onChanged?.call(double.parse(value.toStringAsFixed(2)));
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.leftLabel,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Inter',
                    color: widget.labelColor,
                  ),
            ),
            Text(
              widget.rightLabel,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Inter',
                    color: widget.labelColor,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FullWidthTrackShape extends SliderTrackShape {
  // MODIFIED: Added activeColor field and constructor
  final Color activeColor;
  const _FullWidthTrackShape({required this.activeColor});

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double trackHeight = sliderTheme.trackHeight ?? 2;
    final double trackLeft = offset.dx;
    final double trackTop =
        offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width;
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

    // MODIFIED: Replaced gradient with a solid color from the constructor
    final Paint activePaint = Paint()..color = activeColor;

    // Paint for the inactive part of the track
    final Paint inactivePaint = Paint()
      ..color = sliderTheme.inactiveTrackColor!;

    final Radius trackRadius = Radius.circular(trackRect.height / 2);

    // Paint the active (left) side with the solid color
    context.canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTRB(
            trackRect.left, trackRect.top, thumbCenter.dx, trackRect.bottom),
        topLeft: trackRadius,
        bottomLeft: trackRadius,
      ),
      activePaint,
    );

    // Paint the inactive (right) side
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
      ..color = const Color(0xFF6C85A4)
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

    final textOffset = Offset(
      center.dx - textPainter.width / 2,
      center.dy - textPainter.height / 2,
    );
    textPainter.paint(canvas, textOffset);
  }
}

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

import '/custom_code/widgets/index.dart';
import '/flutter_flow/custom_functions.dart';

class CustomSlider extends StatefulWidget {
  const CustomSlider({
    super.key,
    this.width,
    this.height,
    required this.maximumValue,
    required this.initialValue,
    required this.labelName,
    this.onChanged,
  });

  final double? width;
  final double? height;
  final int maximumValue;
  final int initialValue;
  final String labelName;
  final Future Function()? onChanged;

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  late double _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue
        .toDouble()
        .clamp(0.0, widget.maximumValue.toDouble());
  }

  void _updateValueFromDx(double dx, double sliderWidth, double thumbRadius) {
    final barLeft = thumbRadius;
    final barRight = sliderWidth - thumbRadius;
    double clampedDx = dx.clamp(barLeft, barRight);
    double percent = (clampedDx - barLeft) / (barRight - barLeft);
    final newValue = (percent * widget.maximumValue).round();
    setState(() {
      _currentValue =
          newValue.toDouble().clamp(0.0, widget.maximumValue.toDouble());
    });
    widget.onChanged?.call();
  }

  @override
  void didUpdateWidget(covariant CustomSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue ||
        widget.maximumValue != oldWidget.maximumValue) {
      setState(() {
        _currentValue = widget.initialValue
            .toDouble()
            .clamp(0.0, widget.maximumValue.toDouble());
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final double sliderHeight = (widget.height ?? 32.0).clamp(24.0, 60.0);
    final double sliderWidth =
        (widget.width ?? MediaQuery.of(context).size.width * 0.85)
            .clamp(100.0, 1000.0);

    final double thumbRadius = sliderHeight / 2;
    final double barHeight = sliderHeight * 0.45;
    final double barWidth = sliderWidth - thumbRadius * 2;
    final double barTop = (sliderHeight - barHeight) / 2;

    final double percent = (widget.maximumValue > 0)
        ? (_currentValue / widget.maximumValue).clamp(0.0, 1.0)
        : 0.0;

    final double thumbCenter = thumbRadius + percent * barWidth;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.labelName,
              style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
            ),
            Text(
              '${widget.maximumValue} ml',
              style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                    color: Colors.black54,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onPanDown: (details) {
            _updateValueFromDx(
                details.localPosition.dx, sliderWidth, thumbRadius);
          },
          onPanUpdate: (details) {
            _updateValueFromDx(
                details.localPosition.dx, sliderWidth, thumbRadius);
          },
          child: SizedBox(
            width: sliderWidth,
            height: sliderHeight,
            child: Stack(
              children: [
                // Bar background (centered vertically)
                Positioned(
                  left: thumbRadius,
                  top: barTop,
                  child: Container(
                    width: barWidth,
                    height: barHeight,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE4E9F2),
                      borderRadius: BorderRadius.circular(barHeight / 2),
                    ),
                  ),
                ),
                // Bar active fill (centered vertically)
                Positioned(
                  left: thumbRadius,
                  top: barTop,
                  child: Container(
                    width: (thumbCenter - thumbRadius).clamp(0.0, barWidth),
                    height: barHeight,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF3C8CE7), Color(0xFF00EAFF)],
                      ),
                      borderRadius: BorderRadius.circular(barHeight / 2),
                    ),
                  ),
                ),
                // Thumb (centered vertically, always inside)
                Positioned(
                  left: thumbCenter - thumbRadius,
                  top: 0,
                  child: Container(
                    width: sliderHeight,
                    height: sliderHeight,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x1F000000),
                          blurRadius: 2,
                          spreadRadius: 0,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '=',
                        style: TextStyle(
                          fontSize: sliderHeight * 0.55,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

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

class MeasurementSliderWidget extends StatefulWidget {
  const MeasurementSliderWidget({
    super.key,
    this.width,
    this.height,
    required this.title,
    required this.initialValue,
    required this.minValue,
    required this.maxValue,
    this.showInfoIcon,
    this.backgroundColor,
    this.sliderColor,
    this.textColor,
    this.onValueChanged,
    this.unit,
  });

  final double? width;
  final double? height;
  final String title;
  final double initialValue;
  final double minValue;
  final double maxValue;
  final bool? showInfoIcon;
  final Color? backgroundColor;
  final Color? sliderColor;
  final Color? textColor;
  final Future Function(double? value)? onValueChanged;
  final String? unit;

  @override
  _MeasurementSliderWidgetState createState() =>
      _MeasurementSliderWidgetState();
}

class _MeasurementSliderWidgetState extends State<MeasurementSliderWidget> {
  late double _currentValue;
  late String _displayUnit;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
    _displayUnit = widget.unit?.toUpperCase() ?? 'CM';
  }

  // Getter to expose the current value
  double get currentValue => _currentValue;

  // Format the display value based on unit
  String get formattedValue {
    if (_displayUnit == 'IN') {
      // For inches, show one decimal place
      return _currentValue.toStringAsFixed(1);
    } else {
      // For CM, show whole numbers
      return _currentValue.round().toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? const Color(0xFFF5F5F7),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header with optional info icon and customizable title
          Row(
            children: [
              // Optional info icon
              if (widget.showInfoIcon == true) ...[
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.grey.shade400,
                      width: 1.5,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      'i',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
              ],

              // Customizable title
              Expanded(
                child: Text(
                  widget.title,
                  style: TextStyle(
                    color: widget.textColor ?? const Color(0xFF1D1D1F),
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              // Current value display with dynamic unit
              Text(
                '$formattedValue $_displayUnit',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Custom slider with ruler marks
          Expanded(
            child: Stack(
              children: [
                // Ruler marks
                Positioned.fill(
                  child: CustomPaint(
                    painter: RulerPainter(
                      minValue: widget.minValue,
                      maxValue: widget.maxValue,
                      currentValue: _currentValue,
                      sliderColor:
                          widget.sliderColor ?? const Color(0xFF007AFF),
                    ),
                  ),
                ),

                // Slider
                Positioned.fill(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor:
                          widget.sliderColor ?? const Color(0xFF007AFF),
                      inactiveTrackColor: Colors.grey.shade300,
                      thumbColor: widget.sliderColor ?? const Color(0xFF007AFF),
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 12,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 20,
                      ),
                      trackHeight: 3,
                    ),
                    child: Slider(
                      value: _currentValue,
                      min: widget.minValue,
                      max: widget.maxValue,
                      onChanged: (value) {
                        setState(() {
                          _currentValue = value;
                        });
                        // Call the async callback if provided
                        if (widget.onValueChanged != null) {
                          widget.onValueChanged!(value);
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RulerPainter extends CustomPainter {
  final double minValue;
  final double maxValue;
  final double currentValue;
  final Color sliderColor;

  RulerPainter({
    required this.minValue,
    required this.maxValue,
    required this.currentValue,
    required this.sliderColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade400
      ..strokeWidth = 1;

    final majorPaint = Paint()
      ..color = Colors.grey.shade500
      ..strokeWidth = 2;

    // Draw ruler marks
    const int totalMarks = 20;
    for (int i = 0; i <= totalMarks; i++) {
      final x = (size.width * i) / totalMarks;
      final isMainMark = i % 5 == 0;
      final markHeight = isMainMark ? 15.0 : 8.0;
      final markPaint = isMainMark ? majorPaint : paint;

      canvas.drawLine(
        Offset(x, size.height - 30),
        Offset(x, size.height - 30 + markHeight),
        markPaint,
      );
    }

    // Draw current position indicator
    final currentX =
        ((currentValue - minValue) / (maxValue - minValue)) * size.width;
    final indicatorPaint = Paint()
      ..color = sliderColor
      ..strokeWidth = 2;

    canvas.drawLine(
      Offset(currentX, size.height - 35),
      Offset(currentX, size.height - 10),
      indicatorPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

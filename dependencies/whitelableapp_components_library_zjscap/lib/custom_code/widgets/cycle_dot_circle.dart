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

import 'dart:math';

class CycleDotCircle extends StatefulWidget {
  const CycleDotCircle({
    super.key,
    this.width,
    this.height,
    required this.dayTypes,
    required this.lightModeColor,
    required this.darkModeColor,
  });

  final double? width;
  final double? height;
  final List<String> dayTypes;
  final Color lightModeColor;
  final Color darkModeColor;

  @override
  State<CycleDotCircle> createState() => _CycleDotCircleState();
}

class _CycleDotCircleState extends State<CycleDotCircle> {
  static const double dotSize = 14;
  static const double ringPadding = 2;
  static const double ringThickness = 1.5;
  static const double dotSpacing = 14; // The desired space between dots
  static const double startAngle = -pi / 2; // Start at 12 o'clock

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AspectRatio(
        aspectRatio: 1,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double size =
                min(constraints.maxWidth, constraints.maxHeight);
            final double center = size / 2;
            final double radius =
                center - dotSize / 2 - ringPadding - ringThickness;

            final int totalDots = widget.dayTypes.length;
            final int currentDayIndex = totalDots > 0 ? totalDots - 1 : 0;

            return Stack(
              alignment: Alignment.center,
              children: [
                // --- Dots around the arc ---
                for (int i = 0; i < totalDots; i++)
                  _buildDot(
                    context: context, // Pass context to check theme
                    index: i,
                    radius: radius,
                    center: center,
                    dayType: widget.dayTypes[i],
                    isCurrentDay: i == currentDayIndex,
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Builds a single dot widget and positions it correctly.
  Widget _buildDot({
    required BuildContext context, // Added context
    required int index,
    required double radius,
    required double center,
    required String dayType,
    required bool isCurrentDay,
  }) {
    // (Calculation code is unchanged)
    final double anglePerDot = atan((dotSize + dotSpacing) / radius);
    final double angle = startAngle + index * anglePerDot;
    final double dx = center + cos(angle) * radius;
    final double dy = center + sin(angle) * radius;

    // Check if the current theme is dark mode
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // Determine color based on theme and day type
    final Color determinedDotColor;
    if (dayType.toLowerCase() == 'period') {
      // Select the color based on the current theme
      determinedDotColor =
          isDarkMode ? widget.darkModeColor : widget.lightModeColor;
    } else {
      // Default grey for other day types
      determinedDotColor = Colors.grey[300]!;
    }

    // (Widget creation code is unchanged)
    Widget dot = Container(
      width: dotSize,
      height: dotSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: determinedDotColor,
      ),
    );

    if (isCurrentDay) {
      final double ringSize = dotSize + (ringPadding + ringThickness) * 2;
      return Positioned(
        left: dx - ringSize / 2,
        top: dy - ringSize / 2,
        child: Container(
          width: ringSize,
          height: ringSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: determinedDotColor,
              width: ringThickness,
            ),
          ),
          child: Center(child: dot),
        ),
      );
    }

    return Positioned(
      left: dx - dotSize / 2,
      top: dy - dotSize / 2,
      child: dot,
    );
  }
}

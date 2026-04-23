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

import 'package:gradient_circular_progress_indicator/gradient_circular_progress_indicator.dart';
import 'dart:math' as math;

class GradientBorder extends StatefulWidget {
  const GradientBorder({
    super.key,
    this.width,
    this.height,
    required this.startColor,
    required this.endColor,
    required this.thickness,
  });

  final double? width;
  final double? height;
  final Color startColor;
  final Color endColor;
  final double thickness;

  @override
  State<GradientBorder> createState() => _GradientBorderState();
}

class _GradientBorderState extends State<GradientBorder> {
  @override
  Widget build(BuildContext context) {
    final double width = widget.width ?? 100.0;
    final double height = widget.height ?? 100.0;
    final double circleSize = math.min(width, height);

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Center(
        child: Transform.flip(
          flipX: true,
          child: GradientCircularProgressIndicator(
            size: circleSize,
            stroke: widget.thickness,
            progress: 1.0, // Full circle
            gradient: LinearGradient(
              colors: [widget.startColor, widget.endColor],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
            backgroundColor: Colors.transparent,
          ),
        ),
      ),
    );
  }
}

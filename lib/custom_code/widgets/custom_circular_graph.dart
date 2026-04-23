// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import "package:whitelableapp_components_library_zjscap/backend/schema/structs/index.dart"
    as whitelableapp_components_library_zjscap_data_schema;
import "package:whitelableapp_components_library_zjscap/backend/schema/enums/enums.dart"
    as whitelableapp_components_library_zjscap_enums;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/backend/schema/enums/enums.dart';

import 'dart:math';
import 'package:intl/intl.dart';

class CustomCircularGraph extends StatefulWidget {
  final double? width;
  final double? height;
  final int totalKcals;
  final int proteinG;
  final int carbsG;
  final int fatsG;
  final bool? isCaloriesVisible;

  const CustomCircularGraph({
    super.key,
    this.width,
    this.height,
    required this.totalKcals,
    required this.proteinG,
    required this.carbsG,
    required this.fatsG,
    this.isCaloriesVisible = true,
  });

  @override
  State<CustomCircularGraph> createState() => _CustomCircularGraphState();
}

class _CustomCircularGraphState extends State<CustomCircularGraph> {
  @override
  Widget build(BuildContext context) {
    final double size = widget.width != null && widget.height != null
        ? (widget.width! < widget.height! ? widget.width! : widget.height!)
        : 180;

    return SizedBox(
      width: widget.width ?? size,
      height: widget.height ?? size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _FixedDonutPainter(
              protein: widget.proteinG,
              carbs: widget.carbsG,
              fats: widget.fatsG,
            ),
          ),
          if (widget.isCaloriesVisible ?? true)
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  NumberFormat.decimalPattern().format(widget.totalKcals),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFFFFFF),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Kcal consumed",
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0x80FFFFFF),
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.05,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _FixedDonutPainter extends CustomPainter {
  final int protein;
  final int carbs;
  final int fats;

  _FixedDonutPainter({
    required this.protein,
    required this.carbs,
    required this.fats,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double thickness = 22.0;
    final double gapRadians = 0.04;
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = (size.width / 2) - (thickness / 2);

    final double fKcal = fats * 9.0;
    final double cKcal = carbs * 4.0;
    final double pKcal = protein * 4.0;
    final double sumKcal = fKcal + cKcal + pKcal;

    if (sumKcal == 0) return;

    final double totalGaps = gapRadians * 3;
    final double segmentTotal = 2 * pi - totalGaps;

    final double fSweep = (fKcal / sumKcal) * segmentTotal;
    final double cSweep = (cKcal / sumKcal) * segmentTotal;
    final double pSweep = (pKcal / sumKcal) * segmentTotal;

    double start = -pi / 2.3;

    // === Background Shadows (fixed) ===
    // final Paint outerShadow = Paint()
    //   ..color = const Color(0x1A000000)
    //   ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 6);
    // canvas.drawArc(
    //   Rect.fromCircle(center: center, radius: radius),
    //   0,
    //   2 * pi,
    //   false,
    //   outerShadow,
    // );

    //Inner soft shadow (fixed parser-safe version)
    // final RadialGradient radial = const RadialGradient(
    //   colors: [Color(0x11000000), Colors.transparent],
    //   stops: [0.85, 1.0],
    // );
    // final Paint innerShadow = Paint()
    //   ..shader = radial.createShader(
    //     Rect.fromCircle(center: center, radius: radius - 2),
    //   )
    //   ..style = PaintingStyle.stroke
    //   ..strokeWidth = thickness;
    // canvas.drawArc(
    //   Rect.fromCircle(center: center, radius: radius - 1),
    //   0,
    //   2 * pi,
    //   false,
    //   innerShadow,
    // );

    // === Segment Paints ===

    final Paint fatsPaint = Paint()
      ..strokeWidth = thickness
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFEBCE87), Color(0xFFD79900)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    final Paint carbsPaint = Paint()
      ..strokeWidth = thickness
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFCCCCCC), Color(0xFF636262)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    final Paint proteinPaint = Paint()
      ..strokeWidth = thickness
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFF874627);

    // === Draw Segments ===
    void drawArcWithRadius(Paint paint, double start, double sweep) {
      final Rect arcRect = Rect.fromCircle(center: center, radius: radius);
      final Path path = Path()..addArc(arcRect, start, sweep);
      canvas.drawPath(path, paint);
    }

    drawArcWithRadius(fatsPaint, start, fSweep);

    final Paint glowPaint = Paint()
      ..color = const Color(0x33D79900)
      ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 8);
    // canvas.drawArc(
    //   Rect.fromCircle(center: center, radius: radius),
    //   start,
    //   fSweep,
    //   false,
    //   glowPaint,
    // );

    start += fSweep + gapRadians;
    drawArcWithRadius(carbsPaint, start, cSweep);

    start += cSweep + gapRadians;
    drawArcWithRadius(proteinPaint, start, pSweep);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

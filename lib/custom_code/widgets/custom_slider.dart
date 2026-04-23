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

import 'dart:ui' as ui;
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

class CustomSlider extends StatefulWidget {
  const CustomSlider({
    super.key,
    this.width,
    this.height,
    required this.title,
    required this.subtitle,
    required this.rightTitle,
    required this.initialValue,
    required this.maxValue,
    this.isSubtitleVisible = true,
    this.onChanged,
  });

  final double? width;
  final double? height;
  final String title;
  final String subtitle;
  final String rightTitle;
  final double initialValue;
  final double maxValue;
  final bool isSubtitleVisible;
  final Future Function(double val)? onChanged;

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  late double _value;
  ui.Image? _thumbIcon;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue.clamp(0.0, widget.maxValue);
    _loadThumbImage();
  }

  Future<void> _loadThumbImage() async {
    final url =
        'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/whitelabel-food-cwx4o9/assets/dlyga3it4cdb/ArrowsOutLineHorizontal.png';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final codec = await ui.instantiateImageCodec(response.bodyBytes);
      final frame = await codec.getNextFrame();
      setState(() => _thumbIcon = frame.image);
    } else {
      debugPrint("Failed to load image: ${response.statusCode}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? double.infinity,
      height: 100,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: const Color(0xCCFFFFFF),
                        ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    widget.subtitle,
                    style: FlutterFlowTheme.of(context).bodySmall.copyWith(
                          color: const Color(0x99FFFFFF),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                  ),
                ],
              ),
              if (widget.isSubtitleVisible) const Spacer(),
              if (widget.isSubtitleVisible)
                Text(
                  widget.rightTitle,
                  style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: const Color(0xCCFFFFFF),
                      ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 56,
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 12,
                inactiveTrackColor: const Color(0x1AFFFFFF),
                activeTrackColor: Colors.transparent,
                overlayShape: SliderComponentShape.noOverlay,
                overlayColor: Colors.transparent,
                thumbShape: _CustomThumbShape(icon: _thumbIcon),
                trackShape: GradientSliderTrackShape(),
              ),
              child: Slider(
                value: _value,
                min: 0.0,
                max: widget.maxValue,
                onChanged: (val) async {
                  setState(() => _value = val);
                  if (widget.onChanged != null) {
                    await widget.onChanged!(val);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomThumbShape extends SliderComponentShape {
  final ui.Image? icon;
  const _CustomThumbShape({this.icon});

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => const Size(36, 36);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required Size sizeWithOverflow,
    required SliderThemeData sliderTheme,
    required ui.TextDirection textDirection,
    required double textScaleFactor,
    required double value,
  }) {
    final canvas = context.canvas;

// === Outer Border Circle (28x28) ===
    final outerBorderPaint = Paint()
      ..color = const Color(0x1AFFFFFF) // #FFFFFF1A
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.47;

    canvas.drawCircle(center, 14, outerBorderPaint); // outer circle radius 14

// === Inner Gradient Circle (24x24) ===
    final gradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF382B25), // top
        Color(0xFF2C251C), // bottom
      ],
    );

    final innerRect = Rect.fromCircle(center: center, radius: 12);
    final gradientPaint = Paint()
      ..shader = gradient.createShader(innerRect)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 12, gradientPaint);

// === Icon ===
    if (icon != null) {
      const iconSize = 14.0;
      final rect = Rect.fromCenter(
        center: center,
        width: iconSize,
        height: iconSize,
      );

      paintImage(
        canvas: canvas,
        rect: rect,
        image: icon!,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
        colorFilter: const ColorFilter.mode(
          Color(0x99FFFFFF),
          BlendMode.srcIn,
        ),
      );
    }
  }
}

class GradientSliderTrackShape extends SliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 8;
    final dy = offset.dy + (parentBox.size.height - trackHeight) / 2;
    return Rect.fromLTWH(offset.dx, dy, parentBox.size.width, trackHeight);
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required Animation<double> enableAnimation,
    bool isDiscrete = false,
    bool isEnabled = false,
    required RenderBox parentBox,
    Offset? secondaryOffset,
    required SliderThemeData sliderTheme,
    required ui.TextDirection textDirection,
    required Offset thumbCenter,
  }) {
    final canvas = context.canvas;
    final rect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
    );

    final activeWidth = thumbCenter.dx - rect.left;
    final activeRect =
        Rect.fromLTWH(rect.left, rect.top, activeWidth, rect.height);

    const gradient = LinearGradient(
      colors: [Color(0xFFEBCE87), Color(0xFFD79900)],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );

    final activePaint = Paint()..shader = gradient.createShader(activeRect);
    final inactivePaint = Paint()..color = const Color(0x1AFFFFFF);

    if (activeWidth > 0) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(activeRect, Radius.circular(rect.height / 2)),
        activePaint,
      );
    }

    final inactiveWidth = rect.width - activeWidth;
    if (inactiveWidth > 0) {
      final inactiveRect = Rect.fromLTWH(
        rect.left + activeWidth,
        rect.top,
        inactiveWidth,
        rect.height,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(inactiveRect, Radius.circular(rect.height / 2)),
        inactivePaint,
      );
    }
  }
}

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

import '/custom_code/widgets/index.dart';
import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

class Timeline extends StatefulWidget {
  const Timeline({
    super.key,
    this.width,
    this.height,
    required this.timelineData,
  });

  final double? width;
  final double? height;
  final List<dynamic>? timelineData;

  @override
  State<Timeline> createState() => _TimelineState();
}

class _TimelineState extends State<Timeline> {
  final double hourWidth = 60.0; // pixels per hour column
  final double rowHeight = 108.0; // 🔥 increased vertical spacing
  final double sidePadding = 20.0;
  final double minPillWidth = 48.0;
  final double timelinePadding = 20.0;

  // ---------- Utilities ----------
  Color parseColor(String? hexColor) {
    if (hexColor == null || hexColor.trim().isEmpty)
      return Colors.grey.shade600;
    String hex = hexColor.replaceFirst('#', '').trim();
    if (hex.length == 6) hex = 'FF$hex';
    return Color(int.parse(hex, radix: 16));
  }

  double parseTime(String? timeString) {
    if (timeString == null) return 0.0;
    final s = timeString.trim().toLowerCase();
    if (s.isEmpty) return 0.0;

    final regex = RegExp(r'^(\d{1,2}):(\d{1,2})(am|pm)$', caseSensitive: false);
    final m = regex.firstMatch(s.replaceAll(' ', ''));
    if (m != null) {
      int hour = int.parse(m.group(1)!);
      int minute = int.parse(m.group(2)!);
      String period = m.group(3)!;
      if (period == 'pm' && hour != 12) hour += 12;
      if (period == 'am' && hour == 12) hour = 0;
      return hour + (minute / 60.0);
    }

    final regex2 = RegExp(r'^(\d{1,2})(am|pm)$', caseSensitive: false);
    final m2 = regex2.firstMatch(s.replaceAll(' ', ''));
    if (m2 != null) {
      int hour = int.parse(m2.group(1)!);
      String period = m2.group(2)!;
      if (period == 'pm' && hour != 12) hour += 12;
      if (period == 'am' && hour == 12) hour = 0;
      return hour.toDouble();
    }

    final numeric = double.tryParse(s);
    if (numeric != null) return numeric;

    return 0.0;
  }

  double parseHourFallback(dynamic raw) {
    if (raw == null) return 0.0;
    if (raw is num) return raw.toDouble();
    if (raw is String) return double.tryParse(raw) ?? 0.0;
    return 0.0;
  }

  IconData getIconForActivity(String activity) {
    final a = activity.toLowerCase();
    if (a.contains('breakfast')) return Icons.restaurant;
    if (a.contains('snack')) return Icons.fastfood;
    if (a.contains('drink') || a.contains('water')) return Icons.local_drink;
    if (a.contains('lunch')) return Icons.lunch_dining;
    if (a.contains('dinner')) return Icons.dinner_dining;
    if (a.contains('avoid') || a.contains('sleep')) return Icons.bedtime;
    if (a.contains('exercise') || a.contains('workout'))
      return Icons.fitness_center;
    return Icons.circle;
  }

  // ---------- Parse JSON -> TimelineItem list ----------
  List<TimelineItem> parseTimelineData(List<dynamic> data) {
    final items = <TimelineItem>[];

    for (int i = 0; i < data.length; i++) {
      final entry = data[i] as Map<dynamic, dynamic>;

      double start = parseTime(entry['from_formatted']?.toString());
      double end = parseTime(entry['til_formatted']?.toString());

      if ((start == 0.0 &&
              (entry['from_formatted'] == null ||
                  entry['from_formatted'].toString().trim().isEmpty)) ||
          (end == 0.0 &&
              (entry['til_formatted'] == null ||
                  entry['til_formatted'].toString().trim().isEmpty))) {
        start = parseHourFallback(entry['from_num']);
        end = parseHourFallback(entry['til_num']);
      }

      if (end <= start) end += 24;

      final color = parseColor(entry['hex']?.toString() ?? '');
      final activity = entry['activity']?.toString() ?? '';
      final icon = getIconForActivity(activity);

      // 🔥 Assign lane: top, middle, bottom cycling
      final lane = i % 3; // 0 = top, 1 = middle, 2 = bottom
      final yPos = 40.0 + (lane * rowHeight); // pushes pills down

      items.add(TimelineItem(
        text: activity,
        color: color,
        start: start,
        end: end,
        yPosition: yPos,
        icon: icon,
      ));
    }

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final raw = widget.timelineData ?? [];
    if (raw.isEmpty) return const Center(child: CircularProgressIndicator());

    final items = parseTimelineData(raw);

    double maxEnd = 24.0;
    for (final it in items) {
      if (it.end > maxEnd) maxEnd = it.end;
    }

    final totalWidth = maxEnd * hourWidth + (timelinePadding * 2);
    final totalHeight = 360.0; // fixed compact height since lanes repeat

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: sidePadding),
      child: SizedBox(
        width: totalWidth,
        height: totalHeight,
        child: Stack(
          children: [
            // Hour markers
            ...List.generate((maxEnd.ceil()) + 1, (i) {
              final left = sidePadding + (i * hourWidth);
              final label = i % 24 == 0
                  ? '12 am'
                  : (i % 24 < 12
                      ? '${i % 12} am'
                      : '${(i % 12 == 0 ? 12 : i % 12)} pm');

              return Positioned(
                left: left - (hourWidth / 2),
                top: 0,
                child: Column(
                  children: [
                    SizedBox(
                      width: hourWidth,
                      child: Text(
                        label,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                      ),
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: 1,
                      height: totalHeight - 24,
                      child: CustomPaint(
                        painter: DashedLinePainter(),
                      ),
                    ),
                  ],
                ),
              );
            }),

            // Pills
            ...items.map((item) {
              double left = sidePadding + (item.start * hourWidth);
              double width = (item.end - item.start) * hourWidth;
              if (width < minPillWidth) width = minPillWidth;

              return Positioned(
                left: left,
                top: item.yPosition,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    constraints: BoxConstraints(minWidth: minPillWidth),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: item.color,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(item.icon, size: 14, color: Colors.white),
                        const SizedBox(width: 6),
                        Text(
                          item.text,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

// ---------- TimelineItem + Painter ----------
class TimelineItem {
  final String text;
  final Color color;
  final double start;
  final double end;
  final double yPosition;
  final IconData icon;

  TimelineItem({
    required this.text,
    required this.color,
    required this.start,
    required this.end,
    required this.yPosition,
    required this.icon,
  });
}

class DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1.0;

    const dash = 6.0;
    const gap = 6.0;
    double y = 0.0;
    while (y < size.height) {
      canvas.drawLine(Offset(0, y), Offset(0, y + dash), paint);
      y += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

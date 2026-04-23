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

class CustomFoodTasteGraph extends StatefulWidget {
  const CustomFoodTasteGraph({
    super.key,
    required this.width,
    required this.height,
    required this.data,
  });

  final double width;
  final double height;
  final dynamic data;

  @override
  State<CustomFoodTasteGraph> createState() => _CustomFoodTasteGraphState();
}

class _CustomFoodTasteGraphState extends State<CustomFoodTasteGraph> {
  final List<Map<String, dynamic>> defaultTasteMeta = [
    {"name": "Salty", "color": Color(0xFF60AFFF)},
    {"name": "Savoury", "color": Color(0xFF354671)},
    {"name": "Bitter", "color": Color(0xFF7B3EB2)},
    {"name": "Sour", "color": Color(0xFF70C8FF)},
    {"name": "Spicy", "color": Color(0xFF36BAFF)},
    {"name": "Sweet", "color": Color(0xFFB19BFE)},
  ];

  List<_TasteData> parseTasteData() {
    final Map<String, dynamic> json = widget.data;
    return defaultTasteMeta.map((meta) {
      final String taste = meta["name"];
      return _TasteData(
        name: taste,
        color: meta["color"] as Color,
        percent:
            (json[taste] is int) ? json[taste] : (json[taste] ?? 0).toInt(),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<_TasteData> tasteList = parseTasteData();

    final double barHeight = 45;
    final double radius = 9;
    const double minSegmentWidth = 12;
    const double gap = 3;
    final int total = tasteList.fold(0, (prev, el) => prev + el.percent);
    int shownCount = tasteList.where((d) => d.percent > 0).length;
    double totalGapsWidth = gap * (shownCount - 1).clamp(0, 99);
    double availableWidth = widget.width - widget.width * 0.09 - totalGapsWidth;
    List<double> widths = tasteList.map((taste) {
      if (total == 0) return 0.0;
      double w = availableWidth * (taste.percent / total);
      if (taste.percent > 0 && w < minSegmentWidth) return minSegmentWidth;
      return w;
    }).toList();
    double widthsSum = widths.reduce((a, b) => a + b);
    if (widthsSum > availableWidth) {
      double excess = widthsSum - availableWidth;
      double flexibleSum = widths
          .asMap()
          .entries
          .where((e) => widths[e.key] > minSegmentWidth)
          .map((e) => widths[e.key])
          .fold(0.0, (a, b) => a + b);
      if (flexibleSum > 0) {
        for (int i = 0; i < widths.length; i++) {
          if (widths[i] > minSegmentWidth) {
            widths[i] -= excess * (widths[i] / flexibleSum);
          }
        }
      }
    }
    final List<_TasteData> row1 = tasteList.sublist(0, 3);
    final List<_TasteData> row2 = tasteList.sublist(3);

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 16,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 14, // tighter
          horizontal: widget.width * 0.045,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // --- Bar ---
            LayoutBuilder(
              builder: (context, constraints) {
                final double barContainerWidth = constraints.maxWidth;
                const double barHeight = 45;
                const double radius = 9;
                const double gap = 3;
                const double minSegmentWidth = 12;

                final int total =
                    tasteList.fold(0, (prev, el) => prev + el.percent);
                int shownCount = tasteList.where((d) => d.percent > 0).length;
                double totalGapsWidth = gap * (shownCount - 1).clamp(0, 99);
                double availableWidth = barContainerWidth - totalGapsWidth;

                // 1. Calculate "raw" widths
                List<double> rawWidths = tasteList.map((taste) {
                  if (total == 0) return 0.0;
                  double w = availableWidth * (taste.percent / total);
                  if (taste.percent > 0 && w < minSegmentWidth)
                    return minSegmentWidth;
                  return w;
                }).toList();

                // 2. Convert to integer pixel widths, sum up
                List<int> intWidths = rawWidths.map((w) => w.round()).toList();
                int widthsSum = intWidths.fold(0, (a, b) => a + b);
                int availableIntWidth = availableWidth.round();

                // 3. Adjust largest segment to ensure sum fits *exactly* available width
                if (widthsSum != availableIntWidth) {
                  int delta = widthsSum - availableIntWidth;
                  // Find index of the largest bar
                  int maxIdx = 0;
                  for (int i = 1; i < intWidths.length; i++) {
                    if (intWidths[i] > intWidths[maxIdx]) maxIdx = i;
                  }
                  intWidths[maxIdx] -= delta;
                  if (intWidths[maxIdx] < 0) intWidths[maxIdx] = 0;
                }

                // 4. Render!
                return ClipRRect(
                  borderRadius: BorderRadius.circular(radius),
                  child: SizedBox(
                    width: barContainerWidth,
                    height: barHeight,
                    child: Row(
                      children: [
                        for (int i = 0; i < tasteList.length; i++)
                          if (tasteList[i].percent > 0) ...[
                            Container(
                              width: intWidths[i].toDouble(),
                              height: barHeight,
                              decoration: BoxDecoration(
                                color: tasteList[i].color,
                                borderRadius: BorderRadius.circular(radius),
                              ),
                            ),
                            // Only add gap if not the last shown segment
                            if (i < tasteList.length - 1 &&
                                tasteList
                                    .sublist(i + 1)
                                    .any((d) => d.percent > 0))
                              SizedBox(width: gap),
                          ]
                      ],
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 18), // tighter gap to legend
            _TasteLegendRow(data: row1),
            SizedBox(height: 7), // tighter row gap
            _TasteLegendRow(data: row2),
          ],
        ),
      ),
    );
  }
}

class _TasteData {
  final String name;
  final Color color;
  final int percent;
  _TasteData({
    required this.name,
    required this.color,
    required this.percent,
  });
}

class _TasteLegendRow extends StatelessWidget {
  final List<_TasteData> data;
  const _TasteLegendRow({required this.data});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: data
          .map(
            (taste) => Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: taste.color,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 6),
                Text(
                  taste.name,
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF26314F),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 3),
                Text(
                  "${taste.percent}%",
                  style: TextStyle(
                    fontSize: 15,
                    color: Color(0xFF96A3B2),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}

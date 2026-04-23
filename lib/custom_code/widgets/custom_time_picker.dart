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

import 'package:flutter/cupertino.dart';

class CustomTimePicker extends StatefulWidget {
  const CustomTimePicker({
    super.key,
    this.width,
    this.height,
    required this.onTimePicked,
  });

  final double? width;
  final double? height;
  final Future Function() onTimePicked;

  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  late int selectedHour;
  late int selectedMinute;
  late String selectedPeriod;

  final List<String> periods = ['AM', 'PM'];
  final List<int> hours = List.generate(12, (index) => index + 1);
  final List<int> minutes = List.generate(60, (index) => index);

  @override
  void initState() {
    super.initState();
    final now = TimeOfDay.now();
    selectedHour = now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod;
    selectedMinute = now.minute;
    selectedPeriod = now.period == DayPeriod.am ? 'AM' : 'PM';
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: widget.width ?? 320,
        height: widget.height ?? 280,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF382B25),
              Color(0xFF2C251C),
            ],
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 20,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            // Apply button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(
                        color: const Color(0x1AFFFFFF),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: const [
                            BoxShadow(
                              blurRadius: 0,
                              color: Color(0x4DFFFFFF),
                              offset: Offset(1, 0),
                            )
                          ],
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFDF9500),
                              Color(0xFFD79900),
                            ],
                            stops: [0, 1],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                          borderRadius: BorderRadius.circular(58),
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: Colors.transparent,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            minimumSize: const Size(70, 35),
                          ),
                          onPressed: () async {
                            int hour = selectedHour % 12;
                            if (selectedPeriod == 'PM') hour += 12;
                            if (selectedPeriod == 'AM' && hour == 12) hour = 0;
                            await widget.onTimePicked();
                          },
                          child: const Text(
                            "Apply",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'SF Pro Display',
                              fontSize: 14.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Pickers + dividers
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final double centerY = constraints.maxHeight / 2;
                  const double rowHeight = 40;
                  final double topDividerY = centerY - (rowHeight / 2) + 4;
                  final double bottomDividerY = centerY + (rowHeight / 2) - 4;

                  return Stack(
                    children: [
                      // Row of pickers
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Hour Picker
                          Expanded(
                            child: CupertinoPicker(
                              scrollController: FixedExtentScrollController(
                                initialItem: (hours.indexOf(selectedHour) != -1)
                                    ? hours.indexOf(selectedHour)
                                    : 0,
                              ),
                              itemExtent: 40,
                              diameterRatio: 1.5,
                              useMagnifier: false,
                              onSelectedItemChanged: (i) {
                                setState(() => selectedHour = hours[i]);
                              },
                              selectionOverlay: Container(),
                              children: hours
                                  .map(
                                    (h) => Center(
                                      child: Text(
                                        h.toString().padLeft(2, '0'),
                                        style: TextStyle(
                                          fontSize: h == selectedHour ? 24 : 20,
                                          fontWeight: FontWeight.w400,
                                          color: h == selectedHour
                                              ? const Color(0xFFFFFFFF)
                                              : const Color(0x99FFFFFF),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),

                          // Minute Picker
                          Expanded(
                            child: CupertinoPicker(
                              scrollController: FixedExtentScrollController(
                                initialItem: selectedMinute,
                              ),
                              itemExtent: 40,
                              diameterRatio: 1.5,
                              useMagnifier: false,
                              onSelectedItemChanged: (i) {
                                setState(() => selectedMinute = minutes[i]);
                              },
                              selectionOverlay: Container(),
                              children: minutes
                                  .map(
                                    (m) => Center(
                                      child: Text(
                                        m.toString().padLeft(2, '0'),
                                        style: TextStyle(
                                          fontSize:
                                              m == selectedMinute ? 24 : 20,
                                          fontWeight: FontWeight.w400,
                                          color: m == selectedMinute
                                              ? const Color(0xFFFFFFFF)
                                              : const Color(0x99FFFFFF),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),

                          // AM/PM Picker
                          Expanded(
                            child: CupertinoPicker(
                              scrollController: FixedExtentScrollController(
                                initialItem: periods.indexOf(selectedPeriod),
                              ),
                              itemExtent: 40,
                              diameterRatio: 1.5,
                              useMagnifier: false,
                              onSelectedItemChanged: (i) {
                                setState(() => selectedPeriod = periods[i]);
                              },
                              selectionOverlay: Container(),
                              children: periods
                                  .map(
                                    (p) => Center(
                                      child: Text(
                                        p,
                                        style: TextStyle(
                                          fontSize:
                                              p == selectedPeriod ? 24 : 20,
                                          fontWeight: FontWeight.w400,
                                          color: p == selectedPeriod
                                              ? const Color(0xFFFFFFFF)
                                              : const Color(0x99FFFFFF),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ],
                      ),

                      // Top divider
                      Positioned(
                        top: topDividerY,
                        left: 12,
                        right: 12,
                        child: Container(
                          height: 1,
                          decoration: const BoxDecoration(
                            color: Color(
                                0xFF463E36), // divider color (replaces 10% white overlay)
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF1D1714), // drop shadow color
                                offset: Offset(0, 1),
                                blurRadius: 0,
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Bottom divider
                      Positioned(
                        top: bottomDividerY,
                        left: 12,
                        right: 12,
                        child: Container(
                          height: 1,
                          decoration: const BoxDecoration(
                            color: Color(0xFF463E36),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF1D1714),
                                offset: Offset(0, 1),
                                blurRadius: 0,
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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

import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:flutter_date_pickers/flutter_date_pickers.dart' as dp;

class CustomDateRangePicker extends StatefulWidget {
  const CustomDateRangePicker(
      {super.key,
      this.width,
      this.height,
      required this.cancelButton,
      this.initialStartDate,
      this.initialEndDate,
      this.firstDate,
      this.lastDate,
      this.onDateRangeSelected});

  final double? width;
  final double? height;
  final Widget Function() cancelButton;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final Future Function(DateTime? start, DateTime? end)? onDateRangeSelected;

  @override
  State<CustomDateRangePicker> createState() => _CustomDateRangePickerState();
}

class _CustomDateRangePickerState extends State<CustomDateRangePicker> {
  late dp.DatePeriod _selectedPeriod;

  @override
  void initState() {
    super.initState();
    final start = widget.initialStartDate ?? DateTime.now();
    final end = widget.initialEndDate ?? start.add(const Duration(days: 3));
    _selectedPeriod = dp.DatePeriod(start, end);
  }

  @override
  Widget build(BuildContext context) {
    final DateTime firstDate =
        widget.firstDate ?? DateTime.now().subtract(const Duration(days: 365));
    final DateTime lastDate =
        widget.lastDate ?? DateTime.now().add(const Duration(days: 365));

    return Container(
      width: widget.width ?? 350,
      height: widget.height ?? 420,
      //decoration: BoxDecoration(
      //color: FlutterFlowTheme.of(context).secondaryBackground,
      //borderRadius: BorderRadius.circular(16),
      //),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF382B25), // top color
            Color(0xFF2C251C), // bottom color
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        children: [
          // Calendar picker
          Expanded(
            child: dp.RangePicker(
              selectedPeriod: _selectedPeriod,
              onChanged: (dp.DatePeriod newPeriod) {
                setState(() {
                  _selectedPeriod = newPeriod;
                });
              },
              firstDate: firstDate,
              lastDate: lastDate,
              datePickerStyles: dp.DatePickerRangeStyles(
                selectedPeriodStartDecoration: BoxDecoration(
                  color: Color(
                      0xFFD79900), // your primary dark blue for start 0xFF1B255A Whitelabel
                  shape: BoxShape.circle,
                ),
                selectedPeriodLastDecoration: BoxDecoration(
                  color: Color(
                      0xFFD79900), // your primary dark blue for end 0xFF1B255A Whitelabel
                  shape: BoxShape.circle,
                ),
                selectedPeriodMiddleDecoration: BoxDecoration(
                  color: Color(
                      0xFF382B25), // <--- darker blue for range 0x991B255A Whitelabel
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(12),
                ),
                dayHeaderStyleBuilder: (int weekday) => dp.DayHeaderStyle(
                  textStyle: TextStyle(
                    color: Color(0xFF9E9E9E), // 0x991B255A
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                disabledDateStyle: TextStyle(
                  color: Color(0x4DFFFFFF), //Colors.grey.shade300
                ),
                displayedPeriodTitle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white, //0xFF1B255A
                  letterSpacing: 1,
                ),
                selectedDateStyle: TextStyle(
                  color: Colors.white, // white in selected start/end
                  fontWeight: FontWeight.bold,
                ),
                defaultDateTextStyle: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
                currentDateStyle: TextStyle(
                  color: Color(0xFFD79900),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Padding(
            padding:
                const EdgeInsets.only(left: 8, right: 8, bottom: 12, top: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                widget.cancelButton(),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokeSecondary,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(5, 5, 5, 5),
                          child: Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 4,
                                  color:
                                      FlutterFlowTheme.of(context).dropShadowS2,
                                  offset: Offset(
                                    2,
                                    2,
                                  ),
                                )
                              ],
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context).buttonPrimary2,
                                  FlutterFlowTheme.of(context).buttonPrimary1
                                ],
                                stops: [0, 1],
                                begin: AlignmentDirectional(0, 1),
                                end: AlignmentDirectional(0, -1),
                              ),
                              borderRadius: BorderRadius.circular(58),
                            ),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                                backgroundColor: Colors.transparent,
                                elevation: 0,
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                minimumSize: Size(70, 35),
                              ),
                              onPressed: () async {
                                await widget.onDateRangeSelected?.call(
                                  _selectedPeriod.start,
                                  _selectedPeriod.end,
                                );
                                Navigator.of(context).pop();
                              },
                              child: Text(
                                "Done",
                                style: TextStyle(
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  fontFamily: 'SF Pro Display',
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          )),
                    ],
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

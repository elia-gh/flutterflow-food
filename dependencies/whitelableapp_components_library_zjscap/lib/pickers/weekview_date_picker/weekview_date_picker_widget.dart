import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'weekview_date_picker_model.dart';
export 'weekview_date_picker_model.dart';

class WeekviewDatePickerWidget extends StatefulWidget {
  const WeekviewDatePickerWidget({
    super.key,
    this.onDateSelected,
    this.dates,
    this.selectedDate,
    this.weekDaysFontColor,
    this.weekDaysFontSize,
    this.weekDatesFontSize,
    this.weekDatesFontColor,
    this.selectedDateHighlightColor,
    this.dotColor,
  });

  final Future Function(String dateSelected)? onDateSelected;
  final List<String>? dates;
  final String? selectedDate;
  final Color? weekDaysFontColor;
  final double? weekDaysFontSize;
  final double? weekDatesFontSize;
  final Color? weekDatesFontColor;
  final Color? selectedDateHighlightColor;
  final Color? dotColor;

  @override
  State<WeekviewDatePickerWidget> createState() =>
      _WeekviewDatePickerWidgetState();
}

class _WeekviewDatePickerWidgetState extends State<WeekviewDatePickerWidget> {
  late WeekviewDatePickerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WeekviewDatePickerModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        final currentWeekDates = widget!.dates?.toList() ?? [];

        return Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children:
              List.generate(currentWeekDates.length, (currentWeekDatesIndex) {
            final currentWeekDatesItem =
                currentWeekDates[currentWeekDatesIndex];
            return InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                await widget.onDateSelected?.call(
                  currentWeekDatesItem,
                );
              },
              child: Container(
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: widget!.selectedDate == currentWeekDatesItem
                            ? valueOrDefault<Color>(
                                widget!.selectedDateHighlightColor,
                                FlutterFlowTheme.of(context).weekItemSelected,
                              )
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(100.0),
                      ),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 4.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Text(
                                valueOrDefault<String>(
                                  _model.label
                                      .elementAtOrNull(currentWeekDatesIndex),
                                  'Sun',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: widget!.weekDaysFontColor,
                                      fontSize: widget!.weekDaysFontSize,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Material(
                                color: Colors.transparent,
                                elevation: 0.0,
                                shape: const CircleBorder(),
                                child: ClipOval(
                                  child: Container(
                                    width: 40.0,
                                    height: 40.0,
                                    decoration: BoxDecoration(
                                      color: widget!.selectedDate ==
                                              currentWeekDatesItem
                                          ? FlutterFlowTheme.of(context)
                                              .bgWeekItemIcon
                                          : Colors.transparent,
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: widget!.selectedDate ==
                                                  currentWeekDatesItem
                                              ? 0.0
                                              : 4.0,
                                          color: Color(0x0E000000),
                                          offset: Offset(
                                            0.0,
                                            widget!.selectedDate ==
                                                    currentWeekDatesItem
                                                ? 0.0
                                                : 4.0,
                                          ),
                                          spreadRadius: 0.0,
                                        )
                                      ],
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: widget!.selectedDate ==
                                                currentWeekDatesItem
                                            ? FlutterFlowTheme.of(context)
                                                .strokeCardPrimary
                                            : FlutterFlowTheme.of(context)
                                                .strokeButtonSecondary,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(4.0),
                                      child: Material(
                                        color: Colors.transparent,
                                        elevation: 0.0,
                                        shape: const CircleBorder(),
                                        child: Container(
                                          width: 32.0,
                                          height: 32.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .bgWeekItemIcon,
                                            boxShadow: [
                                              BoxShadow(
                                                blurRadius:
                                                    widget!.selectedDate ==
                                                            currentWeekDatesItem
                                                        ? 0.0
                                                        : 16.0,
                                                color: widget!.selectedDate ==
                                                        currentWeekDatesItem
                                                    ? Colors.transparent
                                                    : FlutterFlowTheme.of(
                                                            context)
                                                        .dropShadowM,
                                                offset: Offset(
                                                  widget!.selectedDate ==
                                                          currentWeekDatesItem
                                                      ? 0.0
                                                      : 4.0,
                                                  widget!.selectedDate ==
                                                          currentWeekDatesItem
                                                      ? 0.0
                                                      : 4.0,
                                                ),
                                                spreadRadius: 0.0,
                                              )
                                            ],
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: widget!.selectedDate ==
                                                      currentWeekDatesItem
                                                  ? FlutterFlowTheme.of(context)
                                                      .strokeButtonSecondary
                                                  : FlutterFlowTheme.of(context)
                                                      .bgWeekItemIcon,
                                              width: 1.0,
                                            ),
                                          ),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Padding(
                                            padding: EdgeInsets.all(4.0),
                                            child: Text(
                                              currentWeekDatesItem,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color: widget!
                                                            .weekDatesFontColor,
                                                        fontSize: widget!
                                                            .weekDatesFontSize,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (widget!.selectedDate ==
                        dateTimeFormat("yMd", getCurrentTimestamp))
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 0.0),
                        child: Material(
                          color: Colors.transparent,
                          elevation: 0.0,
                          shape: const CircleBorder(),
                          child: Container(
                            width: 6.0,
                            height: 6.0,
                            decoration: BoxDecoration(
                              color: widget!.dotColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

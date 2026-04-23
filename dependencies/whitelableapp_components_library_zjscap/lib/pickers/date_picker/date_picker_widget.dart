import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'date_picker_model.dart';
export 'date_picker_model.dart';

class DatePickerWidget extends StatefulWidget {
  const DatePickerWidget({
    super.key,
    this.primaryButtonAction,
    this.secondaryButtonAction,
    this.primaryButtonName,
    this.secondaryButtonName,
    this.buttonsWidth,
    this.buttonsHeight,
    this.buttonsFontSize,
    this.calendarBgColor,
    this.datesFontSize,
    this.selectedDateFontColor,
    this.selectedDateBgColor,
    this.inactiveDatesFontColor,
    this.activeDatesFontColor,
    this.daysFontSize,
    this.daysFontColor,
    this.titleFontSize,
    this.titleFontColor,
    this.iconsColor,
    this.solidDividerColor,
    this.dividerThickness,
  });

  final Future Function(String? selectedDate)? primaryButtonAction;
  final Future Function()? secondaryButtonAction;
  final String? primaryButtonName;
  final String? secondaryButtonName;
  final double? buttonsWidth;
  final double? buttonsHeight;
  final int? buttonsFontSize;
  final Color? calendarBgColor;
  final double? datesFontSize;
  final Color? selectedDateFontColor;
  final Color? selectedDateBgColor;
  final Color? inactiveDatesFontColor;
  final Color? activeDatesFontColor;
  final double? daysFontSize;
  final Color? daysFontColor;
  final double? titleFontSize;
  final Color? titleFontColor;
  final Color? iconsColor;
  final Color? solidDividerColor;
  final double? dividerThickness;

  @override
  State<DatePickerWidget> createState() => _DatePickerWidgetState();
}

class _DatePickerWidgetState extends State<DatePickerWidget> {
  late DatePickerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DatePickerModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGCardPrimary1,
            FlutterFlowTheme.of(context).bGCardPrimary2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          FlutterFlowCalendar(
            color: widget!.selectedDateBgColor!,
            iconColor: widget!.iconsColor,
            weekFormat: false,
            weekStartsMonday: false,
            rowHeight: 48.0,
            onChange: (DateTimeRange? newSelectedDate) async {
              if (_model.calendarSelectedDay == newSelectedDate) {
                return;
              }
              _model.calendarSelectedDay = newSelectedDate;
              _model.selectedDate = _model.calendarSelectedDay?.start;
              safeSetState(() {});
            },
            titleStyle: FlutterFlowTheme.of(context).titleLarge.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: widget!.titleFontColor,
                  fontSize: widget!.titleFontSize,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w500,
                ),
            dayOfWeekStyle: FlutterFlowTheme.of(context).bodyLarge.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: widget!.daysFontColor,
                  fontSize: widget!.daysFontSize,
                  letterSpacing: 0.0,
                ),
            dateStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: widget!.activeDatesFontColor,
                  fontSize: widget!.datesFontSize,
                  letterSpacing: 0.0,
                ),
            selectedDateStyle: FlutterFlowTheme.of(context).titleSmall.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: widget!.selectedDateFontColor,
                  fontSize: widget!.datesFontSize,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.normal,
                ),
            inactiveDateStyle:
                FlutterFlowTheme.of(context).labelMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: widget!.inactiveDatesFontColor,
                      fontSize: widget!.datesFontSize,
                      letterSpacing: 0.0,
                    ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
            child: Container(
              decoration: BoxDecoration(),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Divider(
                    height: widget!.dividerThickness,
                    thickness: widget!.dividerThickness,
                    color: widget!.solidDividerColor,
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: wrapWithModel(
                            model: _model.secondaryButtonModel,
                            updateCallback: () => safeSetState(() {}),
                            child: SecondaryButtonWidget(
                              buttonName: widget!.secondaryButtonName,
                              isDisabled: false,
                              buttonFontSize:
                                  widget!.buttonsFontSize?.toDouble(),
                              buttonWidth: widget!.buttonsWidth,
                              buttonHeight: widget!.buttonsHeight,
                              hasIcon: false,
                              onTap: () async {
                                await widget.secondaryButtonAction?.call();
                              },
                            ),
                          ),
                        ),
                        Expanded(
                          child: wrapWithModel(
                            model: _model.primaryButtonModel,
                            updateCallback: () => safeSetState(() {}),
                            child: PrimaryButtonWidget(
                              buttonWidth: widget!.buttonsWidth,
                              buttonHeight: widget!.buttonsHeight,
                              buttonName: widget!.primaryButtonName,
                              isDisabled: _model.selectedDate == null,
                              buttonFontSize:
                                  widget!.buttonsFontSize?.toDouble(),
                              onTap: () async {
                                await widget.primaryButtonAction?.call(
                                  dateTimeFormat("d/M/y", _model.selectedDate),
                                );
                              },
                            ),
                          ),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ].divide(SizedBox(height: 18.0)),
      ),
    );
  }
}

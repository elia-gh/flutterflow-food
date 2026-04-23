import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pickers/date_picker/date_picker_widget.dart';
import '/pickers/weekview_date_picker/weekview_date_picker_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'picker_test_page_model.dart';
export 'picker_test_page_model.dart';

class PickerTestPageWidget extends StatefulWidget {
  const PickerTestPageWidget({super.key});

  static String routeName = 'PickerTestPage';
  static String routePath = '/pickerTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<PickerTestPageWidget> createState() => _PickerTestPageWidgetState();
}

class _PickerTestPageWidgetState extends State<PickerTestPageWidget> {
  late PickerTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PickerTestPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setDarkModeSetting(context, ThemeMode.dark);
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFFCFBFF),
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 30.0,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
          title: Text(
            'Page Title',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: Colors.white,
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: wrapWithModel(
                        model: _model.weekviewDatePickerModel,
                        updateCallback: () => safeSetState(() {}),
                        child: WeekviewDatePickerWidget(
                          selectedDate: _model.selectedDate,
                          dates: _model.dates,
                          weekDaysFontColor:
                              FlutterFlowTheme.of(context).textPrimary,
                          weekDaysFontSize: 12.0,
                          weekDatesFontSize: 14.0,
                          weekDatesFontColor:
                              FlutterFlowTheme.of(context).textPrimary,
                          selectedDateHighlightColor:
                              FlutterFlowTheme.of(context).gray300,
                          dotColor: FlutterFlowTheme.of(context).textPrimary,
                          onDateSelected: (dateSelected) async {
                            _model.selectedDate = dateSelected;
                            safeSetState(() {});
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                valueOrDefault<String>(
                  _model.selectedDate,
                  'dateSelected',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      letterSpacing: 0.0,
                    ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Builder(
                  builder: (context) => FFButtonWidget(
                    onPressed: () async {
                      await showDialog(
                        context: context,
                        builder: (dialogContext) {
                          return Dialog(
                            elevation: 0,
                            insetPadding: EdgeInsets.zero,
                            backgroundColor: Colors.transparent,
                            alignment: AlignmentDirectional(0.0, 0.0)
                                .resolve(Directionality.of(context)),
                            child: WebViewAware(
                              child: GestureDetector(
                                onTap: () {
                                  FocusScope.of(dialogContext).unfocus();
                                  FocusManager.instance.primaryFocus?.unfocus();
                                },
                                child: DatePickerWidget(
                                  primaryButtonName: 'Done',
                                  secondaryButtonName: 'Cancel',
                                  buttonsWidth:
                                      MediaQuery.sizeOf(context).width * 0.40,
                                  buttonsHeight: 28.0,
                                  buttonsFontSize: 14,
                                  calendarBgColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  datesFontSize: 20.0,
                                  selectedDateFontColor:
                                      FlutterFlowTheme.of(context).info,
                                  selectedDateBgColor:
                                      FlutterFlowTheme.of(context).textPrimary,
                                  inactiveDatesFontColor:
                                      FlutterFlowTheme.of(context).gray400,
                                  activeDatesFontColor:
                                      FlutterFlowTheme.of(context)
                                          .labelsPrimary,
                                  daysFontSize: 13.0,
                                  daysFontColor: FlutterFlowTheme.of(context)
                                      .labelsTertiary,
                                  titleFontSize: 16.0,
                                  titleFontColor:
                                      FlutterFlowTheme.of(context).textPrimary,
                                  iconsColor:
                                      FlutterFlowTheme.of(context).iconPrimary,
                                  solidDividerColor: Color(0x1A000000),
                                  dividerThickness: 1.0,
                                  primaryButtonAction: (selectedDate) async {
                                    _model.selectedDate = selectedDate;
                                    safeSetState(() {});
                                    Navigator.pop(context);
                                  },
                                  secondaryButtonAction: () async {
                                    Navigator.pop(context);
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                    text: 'Native Calendar',
                    options: FFButtonOptions(
                      height: 40.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle: FlutterFlowTheme.of(context)
                          .titleSmall
                          .override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: Colors.white,
                            letterSpacing: 0.0,
                          ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
              ),
            ].divide(SizedBox(height: 15.0)),
          ),
        ),
      ),
    );
  }
}

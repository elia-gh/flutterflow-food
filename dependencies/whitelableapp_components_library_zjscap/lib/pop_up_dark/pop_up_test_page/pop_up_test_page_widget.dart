import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pop_up_dark/pop_up_white_countdown_timer/pop_up_white_countdown_timer_widget.dart';
import '/pop_up_dark/popup_dark_confirmation_dialog/popup_dark_confirmation_dialog_widget.dart';
import '/pop_up_dark/popup_dark_countdown_timer/popup_dark_countdown_timer_widget.dart';
import '/pop_up_dark/popup_light_confirmation_dialog/popup_light_confirmation_dialog_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'pop_up_test_page_model.dart';
export 'pop_up_test_page_model.dart';

class PopUpTestPageWidget extends StatefulWidget {
  const PopUpTestPageWidget({super.key});

  static String routeName = 'PopUpTestPage';
  static String routePath = '/popUpTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<PopUpTestPageWidget> createState() => _PopUpTestPageWidgetState();
}

class _PopUpTestPageWidgetState extends State<PopUpTestPageWidget> {
  late PopUpTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PopUpTestPageModel());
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
        backgroundColor: Color(0xFFDDEBFD),
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: true,
          title: Text(
            'Pop up',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: Colors.white,
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Padding(
              padding: EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    wrapWithModel(
                      model: _model.popupDarkCountdownTimerModel,
                      updateCallback: () => safeSetState(() {}),
                      child: PopupDarkCountdownTimerWidget(
                        labelText1: 'Full Extension Plank',
                        labelText2: 'You\'re almost done!',
                        labelText3: 'Next: Rest 30s',
                        labelText4: 'Skip Exercise',
                        labelText4Icon: Icon(
                          FFIcons.krightOpenBig,
                          color: FlutterFlowTheme.of(context).buttonPrimary2,
                          size: 16.0,
                        ),
                        timer: 10000.0,
                        skipExerciseAction: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Skip Exercise'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    wrapWithModel(
                      model: _model.popUpWhiteCountdownTimerModel,
                      updateCallback: () => safeSetState(() {}),
                      child: PopUpWhiteCountdownTimerWidget(
                        labelText1: 'Rest time',
                        labelText2: 'Continue',
                        labelText2Icon: Icon(
                          FFIcons.krightOpenBig,
                          color: FlutterFlowTheme.of(context).buttonPrimary1,
                          size: 16.0,
                        ),
                        timerInMs: 20000,
                        continueAction: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Redirect to next page'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    wrapWithModel(
                      model: _model.popupDarkConfirmationDialogModel,
                      updateCallback: () => safeSetState(() {}),
                      child: PopupDarkConfirmationDialogWidget(
                        labelText1: 'Quitting Workout?',
                        labelText2:
                            'Are you sure you want to quit your workout?  Click below button.',
                        button1Action: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Quit now'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        button2Action: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Resume work out'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    wrapWithModel(
                      model: _model.popupLightConfirmationDialogModel,
                      updateCallback: () => safeSetState(() {}),
                      child: PopupLightConfirmationDialogWidget(
                        labelText1: 'Quitting Workout?',
                        labelText2:
                            'Are you sure you want to quit your workout?  Click below button.',
                        button1Action: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Quit Now!'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        button2Action: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Resume work out'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ].divide(SizedBox(height: 30.0)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

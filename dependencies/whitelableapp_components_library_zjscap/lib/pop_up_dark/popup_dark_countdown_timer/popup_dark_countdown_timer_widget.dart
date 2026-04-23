import '/buttons/button_indicator/button_indicator_widget.dart';
import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/stepper_progress_bar/stepper_progress_bar_widget.dart';
import 'dart:ui';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'popup_dark_countdown_timer_model.dart';
export 'popup_dark_countdown_timer_model.dart';

class PopupDarkCountdownTimerWidget extends StatefulWidget {
  const PopupDarkCountdownTimerWidget({
    super.key,
    required this.labelText1,
    required this.labelText2,
    required this.labelText3,
    required this.labelText4,
    required this.labelText4Icon,
    required this.timer,
    required this.skipExerciseAction,
  });

  final String? labelText1;
  final String? labelText2;
  final String? labelText3;
  final String? labelText4;
  final Widget? labelText4Icon;
  final double? timer;
  final Future Function()? skipExerciseAction;

  @override
  State<PopupDarkCountdownTimerWidget> createState() =>
      _PopupDarkCountdownTimerWidgetState();
}

class _PopupDarkCountdownTimerWidgetState
    extends State<PopupDarkCountdownTimerWidget> {
  late PopupDarkCountdownTimerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PopupDarkCountdownTimerModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 359.0,
      height: 490.0,
      decoration: BoxDecoration(
        color: Color(0x80000000),
        boxShadow: [
          BoxShadow(
            blurRadius: 36.0,
            color: Color(0x33000000),
            offset: Offset(0.0, 0.0),
          )
        ],
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(
          color: Color(0x33FFFFFF),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
              child: Container(
                width: double.infinity,
                height: 92.0,
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        widget!.labelText1,
                        'Label Text 1',
                      ),
                      textAlign: TextAlign.start,
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textColorGray,
                            fontSize: 20.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 60.0,
                      decoration: BoxDecoration(),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            FlutterFlowTimer(
                              initialTime: (widget!.timer!).toInt(),
                              getDisplayTime: (value) =>
                                  StopWatchTimer.getDisplayTime(
                                value,
                                hours: false,
                                milliSecond: false,
                              ),
                              controller: _model.timerController,
                              updateStateInterval: Duration(milliseconds: 1000),
                              onChanged: (value, displayTime, shouldUpdate) {
                                _model.timerMilliseconds = value;
                                _model.timerValue = displayTime;
                                if (shouldUpdate) safeSetState(() {});
                              },
                              textAlign: TextAlign.start,
                              style: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context).info,
                                    fontSize: 48.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                            Text(
                              's',
                              style: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context).info,
                                    fontSize: 48.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              height: 100.0,
              decoration: BoxDecoration(),
              child: wrapWithModel(
                model: _model.buttonIndicatorModel,
                updateCallback: () => safeSetState(() {}),
                child: ButtonIndicatorWidget(
                  containerDiameter: 100.0,
                  runTimeSeconds: (widget!.timer!) / 1000,
                  onTapStartAction: () async {
                    _model.timerController.onStartTimer();
                  },
                  onResetTimerAction: () async {
                    _model.timerController.onResetTimer();
                  },
                  onTapPauseAction: () async {},
                ),
              ),
            ),
            Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              height: 49.44,
              decoration: BoxDecoration(),
              child: Visibility(
                visible: _model.timerMilliseconds <= 5000,
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                    child: Text(
                      valueOrDefault<String>(
                        widget!.labelText2,
                        'Label Text 2',
                      ),
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textColorGray,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              width: double.infinity,
              height: 93.87,
              decoration: BoxDecoration(),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(15.0, 8.0, 15.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: MediaQuery.sizeOf(context).width * 0.35,
                            height: 24.0,
                            decoration: BoxDecoration(),
                            child: Text(
                              valueOrDefault<String>(
                                widget!.labelText3,
                                'Label Text 3',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textColorGray,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ),
                          Container(
                            width: MediaQuery.sizeOf(context).width * 0.35,
                            height: 24.0,
                            decoration: BoxDecoration(),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      1.0, 0.0, 0.0, 0.0),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      await widget.skipExerciseAction?.call();
                                    },
                                    child: GradientText(
                                      valueOrDefault<String>(
                                        widget!.labelText4,
                                        'Label Text 4',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            color: FlutterFlowTheme.of(context)
                                                .buttonPrimary1,
                                            letterSpacing: 0.0,
                                          ),
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimary2,
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimary1
                                      ],
                                      gradientDirection: GradientDirection.ttb,
                                      gradientType: GradientType.linear,
                                    ),
                                  ),
                                ),
                                Icon(
                                  FFIcons.kcaretRight1,
                                  color: FlutterFlowTheme.of(context)
                                      .buttonPrimary2,
                                  size: 16.0,
                                ),
                              ].divide(SizedBox(width: 5.0)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.stepperProgressBarModel,
                    updateCallback: () => safeSetState(() {}),
                    child: StepperProgressBarWidget(
                      stepCount: 13,
                      currentStep: 4,
                      activeGradientColor1:
                          FlutterFlowTheme.of(context).buttonPrimary1,
                      activeGradientColor2:
                          FlutterFlowTheme.of(context).buttonPrimary2,
                      inactiveColor: FlutterFlowTheme.of(context).grey200,
                      width: 330.0,
                      height: 12.0,
                      borderRadius: 100.0,
                    ),
                  ),
                ].divide(SizedBox(height: 20.0)),
              ),
            ),
          ].divide(SizedBox(height: 30.0)),
        ),
      ),
    );
  }
}

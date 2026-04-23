import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'pop_up_white_countdown_timer_model.dart';
export 'pop_up_white_countdown_timer_model.dart';

class PopUpWhiteCountdownTimerWidget extends StatefulWidget {
  const PopUpWhiteCountdownTimerWidget({
    super.key,
    required this.labelText1,
    required this.labelText2,
    required this.labelText2Icon,
    required this.continueAction,
    required this.timerInMs,
  });

  final String? labelText1;
  final String? labelText2;
  final Widget? labelText2Icon;
  final Future Function()? continueAction;
  final int? timerInMs;

  @override
  State<PopUpWhiteCountdownTimerWidget> createState() =>
      _PopUpWhiteCountdownTimerWidgetState();
}

class _PopUpWhiteCountdownTimerWidgetState
    extends State<PopUpWhiteCountdownTimerWidget> {
  late PopUpWhiteCountdownTimerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PopUpWhiteCountdownTimerModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.timerController.onStartTimer();
    });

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
      height: 459.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).cardBg,
        boxShadow: [
          BoxShadow(
            blurRadius: 36.0,
            color: FlutterFlowTheme.of(context).secondaryBackground,
            offset: Offset(0.0, 0.0),
          )
        ],
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(
          color: Color(0x4DFFFFFF),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              height: 111.55,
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
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FlutterFlowTimer(
                        initialTime: widget!.timerInMs!,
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
                            .displayLarge
                            .override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textPrimary,
                              fontSize: 48.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                      Text(
                        's',
                        style: FlutterFlowTheme.of(context)
                            .displayLarge
                            .override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textPrimary,
                              fontSize: 48.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  await widget.continueAction?.call();
                  _model.timerController.onStopTimer();
                },
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(1.0, 0.0, 0.0, 0.0),
                      child: GradientText(
                        valueOrDefault<String>(
                          widget!.labelText2,
                          'Label Text 4',
                        ),
                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color:
                                  FlutterFlowTheme.of(context).buttonPrimary1,
                              letterSpacing: 0.0,
                            ),
                        colors: [
                          FlutterFlowTheme.of(context).buttonPrimary2,
                          FlutterFlowTheme.of(context).buttonPrimary1
                        ],
                        gradientDirection: GradientDirection.ttb,
                        gradientType: GradientType.linear,
                      ),
                    ),
                    widget!.labelText2Icon!,
                  ].divide(SizedBox(width: 4.0)),
                ),
              ),
            ),
          ].divide(SizedBox(height: 48.0)),
        ),
      ),
    );
  }
}

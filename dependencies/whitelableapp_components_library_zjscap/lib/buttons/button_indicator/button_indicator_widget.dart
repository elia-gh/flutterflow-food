import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/instant_timer.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'button_indicator_model.dart';
export 'button_indicator_model.dart';

class ButtonIndicatorWidget extends StatefulWidget {
  const ButtonIndicatorWidget({
    super.key,
    required this.containerDiameter,
    required this.runTimeSeconds,
    this.onTapStartAction,
    required this.onResetTimerAction,
    this.onTapPauseAction,
  });

  final double? containerDiameter;
  final double? runTimeSeconds;
  final Future Function()? onTapStartAction;
  final Future Function()? onResetTimerAction;
  final Future Function()? onTapPauseAction;

  @override
  State<ButtonIndicatorWidget> createState() => _ButtonIndicatorWidgetState();
}

class _ButtonIndicatorWidgetState extends State<ButtonIndicatorWidget> {
  late ButtonIndicatorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ButtonIndicatorModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.totalSeconds = widget!.runTimeSeconds;
      _model.remainingSeconds = widget!.runTimeSeconds;
      safeSetState(() {});
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        if (_model.indicatorStatus == 'isFinished') {
          await widget.onResetTimerAction?.call();
          _model.remainingSeconds = widget!.runTimeSeconds;
          _model.progressValue = 1.0;
          _model.indicatorStatus = 'isPaused';
          safeSetState(() {});
          return;
        }
        if (_model.indicatorStatus == 'isPlaying') {
          _model.instantTimer?.cancel();
          _model.indicatorStatus = 'isPaused';
          safeSetState(() {});
          await widget.onTapPauseAction?.call();
          return;
        } else {
          await widget.onTapStartAction?.call();
          _model.indicatorStatus = 'isPlaying';
          _model.instantTimer = InstantTimer.periodic(
            duration: Duration(milliseconds: 1000),
            callback: (timer) async {
              _model.remainingSeconds = _model.remainingSeconds! + -1.0;
              safeSetState(() {});
              _model.progressValue =
                  (_model.remainingSeconds!) / (_model.totalSeconds!);
              if (_model.remainingSeconds == 0.0) {
                _model.indicatorStatus = 'isFinished';
                safeSetState(() {});
                _model.instantTimer?.cancel();
                return;
              }
            },
            startImmediately: true,
          );
        }
      },
      child: Container(
        width: 100.0,
        height: 100.0,
        decoration: BoxDecoration(
          color: () {
            if (_model.indicatorStatus == 'isPlaying') {
              return Color(0xFF383A41);
            } else if (_model.indicatorStatus == 'isPaused') {
              return FlutterFlowTheme.of(context).colorsBlue;
            } else {
              return FlutterFlowTheme.of(context).badgeGreen;
            }
          }(),
          boxShadow: [
            BoxShadow(
              blurRadius: 38.0,
              color: Color(0x80000000),
              offset: Offset(
                12.0,
                12.0,
              ),
              spreadRadius: 3.0,
            )
          ],
          shape: BoxShape.circle,
          border: Border.all(
            color: Color(0x4DFFFFFF),
          ),
        ),
        child: Stack(
          alignment: AlignmentDirectional(0.0, 0.0),
          children: [
            if (_model.indicatorStatus == 'isPlaying')
              CircularPercentIndicator(
                percent: valueOrDefault<double>(
                  _model.progressValue,
                  0.0,
                ),
                radius: 45.0,
                lineWidth: 4.0,
                animation: true,
                animateFromLastPercent: true,
                progressColor: FlutterFlowTheme.of(context).colorsBlue,
                backgroundColor: valueOrDefault<Color>(
                  _model.remainingSeconds! < 0.0
                      ? Color(0x33FFFFFF)
                      : Color(0xFF2A2C32),
                  Color(0x4CFFFFFF),
                ),
              ),
            Builder(
              builder: (context) {
                if (_model.indicatorStatus == 'isPlaying') {
                  return Icon(
                    Icons.pause,
                    color: FlutterFlowTheme.of(context).gray800,
                    size: 24.0,
                  );
                } else if (_model.indicatorStatus == 'isPaused') {
                  return Icon(
                    Icons.play_arrow,
                    color: Colors.white,
                    size: 24.0,
                  );
                } else {
                  return Icon(
                    Icons.check_sharp,
                    color: Colors.white,
                    size: 24.0,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

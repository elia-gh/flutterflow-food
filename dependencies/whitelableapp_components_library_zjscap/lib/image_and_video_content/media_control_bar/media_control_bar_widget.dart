import '/flutter_flow/flutter_flow_timer.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:stop_watch_timer/stop_watch_timer.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'media_control_bar_model.dart';
export 'media_control_bar_model.dart';

class MediaControlBarWidget extends StatefulWidget {
  const MediaControlBarWidget({
    super.key,
    this.timer,
    this.playbackSpeed,
    this.leadingIcon,
    this.stepCount,
    this.currentStep,
    this.trailingIcon,
    this.onTap,
  });

  final double? timer;
  final double? playbackSpeed;
  final Widget? leadingIcon;
  final int? stepCount;
  final int? currentStep;
  final Widget? trailingIcon;
  final Future Function()? onTap;

  @override
  State<MediaControlBarWidget> createState() => _MediaControlBarWidgetState();
}

class _MediaControlBarWidgetState extends State<MediaControlBarWidget> {
  late MediaControlBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MediaControlBarModel());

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
      width: double.infinity,
      height: 50.0,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0xB3DAE5ED),
            offset: Offset(
              2.0,
              2.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGCardPrimary1,
            FlutterFlowTheme.of(context).bGCardPrimary2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: Color(0x4DFFFFFF),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                await widget.onTap?.call();
              },
              child: widget!.leadingIcon!,
            ),
            SizedBox(
              height: 10.0,
              child: VerticalDivider(
                thickness: 1.0,
                color: FlutterFlowTheme.of(context).grey200,
              ),
            ),
            FlutterFlowTimer(
              initialTime: (widget!.timer!).toInt(),
              getDisplayTime: (value) => StopWatchTimer.getDisplayTime(
                value,
                hours: false,
                milliSecond: false,
              ),
              controller: _model.currentTimeController,
              updateStateInterval: Duration(milliseconds: 1000),
              onChanged: (value, displayTime, shouldUpdate) {
                _model.currentTimeMilliseconds = value;
                _model.currentTimeValue = displayTime;
                if (shouldUpdate) safeSetState(() {});
              },
              textAlign: TextAlign.start,
              style: FlutterFlowTheme.of(context).labelMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).textPrimary,
                    letterSpacing: 0.0,
                  ),
            ),
            LinearPercentIndicator(
              percent: 0.5,
              width: 60.0,
              lineHeight: 12.0,
              animation: true,
              animateFromLastPercent: true,
              progressColor: FlutterFlowTheme.of(context).buttonPrimary1,
              backgroundColor: FlutterFlowTheme.of(context).gray300,
              barRadius: Radius.circular(16.0),
              padding: EdgeInsets.zero,
            ),
            FlutterFlowTimer(
              initialTime: (widget!.timer!).toInt(),
              getDisplayTime: (value) => StopWatchTimer.getDisplayTime(
                value,
                hours: false,
                milliSecond: false,
              ),
              controller: _model.totalDurationController,
              updateStateInterval: Duration(milliseconds: 1000),
              onChanged: (value, displayTime, shouldUpdate) {
                _model.totalDurationMilliseconds = value;
                _model.totalDurationValue = displayTime;
                if (shouldUpdate) safeSetState(() {});
              },
              textAlign: TextAlign.start,
              style: FlutterFlowTheme.of(context).labelMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).textPrimary,
                    letterSpacing: 0.0,
                  ),
            ),
            SizedBox(
              height: 10.0,
              child: VerticalDivider(
                thickness: 1.0,
                color: FlutterFlowTheme.of(context).grey200,
              ),
            ),
            Text(
              valueOrDefault<String>(
                widget!.playbackSpeed?.toString(),
                '2X',
              ),
              style: FlutterFlowTheme.of(context).labelMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).iconSecondary,
                    fontSize: 12.0,
                    letterSpacing: 0.0,
                  ),
            ),
            SizedBox(
              height: 10.0,
              child: VerticalDivider(
                thickness: 1.0,
                color: FlutterFlowTheme.of(context).grey200,
              ),
            ),
            widget!.trailingIcon!,
          ].divide(SizedBox(width: 5.0)),
        ),
      ),
    );
  }
}

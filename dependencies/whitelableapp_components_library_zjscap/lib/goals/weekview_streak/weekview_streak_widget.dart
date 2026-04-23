import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'weekview_streak_model.dart';
export 'weekview_streak_model.dart';

class WeekviewStreakWidget extends StatefulWidget {
  const WeekviewStreakWidget({
    super.key,
    this.containerRadius,
    this.containerColor,
    this.innerPadding,
    this.label,
    this.streakContainerColor,
    this.streakIcon,
    this.streak,
  });

  final double? containerRadius;
  final Color? containerColor;
  final double? innerPadding;
  final String? label;
  final Color? streakContainerColor;
  final Widget? streakIcon;
  final List<bool>? streak;

  @override
  State<WeekviewStreakWidget> createState() => _WeekviewStreakWidgetState();
}

class _WeekviewStreakWidgetState extends State<WeekviewStreakWidget> {
  late WeekviewStreakModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WeekviewStreakModel());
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
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: FlutterFlowTheme.of(context).dropShadowM,
            offset: Offset(
              2.0,
              2.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).cardGradient1,
            FlutterFlowTheme.of(context).cardGradient2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, -0.87),
          end: AlignmentDirectional(1.0, 0.87),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.innerPadding,
          16.0,
        )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget!.label != null && widget!.label != '')
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                child: Text(
                  valueOrDefault<String>(
                    widget!.label,
                    'Huzzah! You’re on a 3-Day Streak',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        fontSize: 18.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            Builder(
              builder: (context) {
                final streak = widget!.streak?.toList() ?? [];

                return Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(streak.length, (streakIndex) {
                    final streakItem = streak[streakIndex];
                    return Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: 32.0,
                          height: 32.0,
                          decoration: BoxDecoration(
                            color: streakItem == true
                                ? FlutterFlowTheme.of(context)
                                    .streakIconContainer
                                : Colors.transparent,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: FlutterFlowTheme.of(context)
                                  .streakIconContainer,
                              width: 2.0,
                            ),
                          ),
                          child: Visibility(
                            visible: streakItem == true,
                            child: Icon(
                              Icons.local_fire_department,
                              color: FlutterFlowTheme.of(context).streakicon,
                              size: 24.0,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 12.0, 0.0, 0.0),
                          child: Text(
                            () {
                              if (streakIndex == 0) {
                                return 'M';
                              } else if (streakIndex == 1) {
                                return 'T';
                              } else if (streakIndex == 2) {
                                return 'W';
                              } else if (streakIndex == 3) {
                                return 'T';
                              } else if (streakIndex == 4) {
                                return 'F';
                              } else {
                                return 'S';
                              }
                            }(),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                      ],
                    );
                  }),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

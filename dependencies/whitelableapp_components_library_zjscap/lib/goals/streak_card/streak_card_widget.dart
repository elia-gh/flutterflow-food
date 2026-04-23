import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'streak_card_model.dart';
export 'streak_card_model.dart';

class StreakCardWidget extends StatefulWidget {
  const StreakCardWidget({
    super.key,
    this.innerPadding,
    this.containerRadius,
    this.containerHeight,
    this.streak,
  });

  final double? innerPadding;
  final double? containerRadius;
  final double? containerHeight;
  final int? streak;

  @override
  State<StreakCardWidget> createState() => _StreakCardWidgetState();
}

class _StreakCardWidgetState extends State<StreakCardWidget> {
  late StreakCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StreakCardModel());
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
      height: valueOrDefault<double>(
        widget!.containerHeight,
        136.0,
      ),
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
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          12.0,
        )),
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  valueOrDefault<String>(
                    widget!.streak?.toString(),
                    '0',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        fontSize: 40.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 0.0, 5.0),
                  child: Text(
                    'days',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: 16.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              ],
            ),
            Text(
              'Current Streak',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).textSecondary,
                    fontSize: 12.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w300,
                  ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                if (widget!.streak! >= 1)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 4.0, 0.0),
                    child: Container(
                      width: 23.0,
                      height: 23.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).streakIconContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.local_fire_department,
                        color: FlutterFlowTheme.of(context).streakicon,
                        size: 16.0,
                      ),
                    ),
                  ),
                if (widget!.streak! >= 2)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 4.0, 0.0),
                    child: Container(
                      width: 23.0,
                      height: 23.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).streakIconContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.local_fire_department,
                        color: FlutterFlowTheme.of(context).streakicon,
                        size: 16.0,
                      ),
                    ),
                  ),
                if (widget!.streak! >= 3)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 4.0, 0.0),
                    child: Container(
                      width: 23.0,
                      height: 23.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).streakIconContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.local_fire_department,
                        color: FlutterFlowTheme.of(context).streakicon,
                        size: 16.0,
                      ),
                    ),
                  ),
                if (widget!.streak! >= 4)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 4.0, 0.0),
                    child: Container(
                      width: 23.0,
                      height: 23.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).streakIconContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.local_fire_department,
                        color: FlutterFlowTheme.of(context).streakicon,
                        size: 16.0,
                      ),
                    ),
                  ),
                if (widget!.streak! >= 5)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 4.0, 0.0),
                    child: Container(
                      width: 23.0,
                      height: 23.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).streakIconContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.local_fire_department,
                        color: FlutterFlowTheme.of(context).streakicon,
                        size: 16.0,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'dart:math' as math;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'goals_velocity_model.dart';
export 'goals_velocity_model.dart';

class GoalsVelocityWidget extends StatefulWidget {
  const GoalsVelocityWidget({
    super.key,
    this.innerPadding,
    this.containerRadius,
    this.containerHeight,
    this.angle,
    this.staus,
  });

  final double? innerPadding;
  final double? containerRadius;
  final double? containerHeight;
  final double? angle;
  final String? staus;

  @override
  State<GoalsVelocityWidget> createState() => _GoalsVelocityWidgetState();
}

class _GoalsVelocityWidgetState extends State<GoalsVelocityWidget> {
  late GoalsVelocityModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GoalsVelocityModel());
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
          12.0,
        )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                wrapWithModel(
                  model: _model.iconButtonModel,
                  updateCallback: () => safeSetState(() {}),
                  child: IconButtonWidget(
                    buttonDiameter: 28.0,
                    borderColor: FlutterFlowTheme.of(context).iconButtonOutline,
                    innerPadding: 2.0,
                    buttonColor: FlutterFlowTheme.of(context).iconButtonBG,
                    isGradient: false,
                    buttonIcon: Icon(
                      Icons.bar_chart,
                      color: FlutterFlowTheme.of(context).iconSecondary,
                      size: 12.0,
                    ),
                    isDisabled: false,
                    onTapAction: () async {},
                  ),
                ),
                Text(
                  'My Velocity',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        letterSpacing: 0.0,
                      ),
                ),
              ].divide(SizedBox(width: 6.0)),
            ),
            Stack(
              alignment: AlignmentDirectional(0.0, 1.0),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    'packages/whitelableapp_components_library_zjscap/assets/images/Graph_(2).png',
                    height: 63.0,
                    fit: BoxFit.cover,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Transform.rotate(
                      angle: widget!.angle! * (math.pi / 180),
                      child: Icon(
                        Icons.location_pin,
                        color: FlutterFlowTheme.of(context).primaryText,
                        size: 16.0,
                      ),
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget!.staus,
                        'GOOD',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            fontSize: 8.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
              ],
            ),
            Container(
              width: 127.0,
              decoration: BoxDecoration(),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Slow',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: FlutterFlowTheme.of(context).textSecondary,
                          fontSize: 9.0,
                          letterSpacing: 0.0,
                        ),
                  ),
                  Text(
                    'Amazing',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: FlutterFlowTheme.of(context).textSecondary,
                          fontSize: 9.0,
                          letterSpacing: 0.0,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

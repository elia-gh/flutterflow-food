import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dynamic_badge_model.dart';
export 'dynamic_badge_model.dart';

class DynamicBadgeWidget extends StatefulWidget {
  const DynamicBadgeWidget({
    super.key,
    this.fontcolor,
    this.fontsize,
    this.label,
    this.bgColor1,
    this.bgColor2,
    this.dropShadowColor,
    this.borderColor,
    this.borderRadius,
    this.gradientAngleDegrees,
    this.xPadding,
    this.yPadding,
  });

  final Color? fontcolor;
  final double? fontsize;
  final String? label;
  final Color? bgColor1;
  final Color? bgColor2;
  final Color? dropShadowColor;
  final Color? borderColor;
  final double? borderRadius;
  final double? gradientAngleDegrees;
  final double? xPadding;
  final double? yPadding;

  @override
  State<DynamicBadgeWidget> createState() => _DynamicBadgeWidgetState();
}

class _DynamicBadgeWidgetState extends State<DynamicBadgeWidget> {
  late DynamicBadgeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DynamicBadgeModel());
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
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: valueOrDefault<Color>(
              widget!.dropShadowColor,
              FlutterFlowTheme.of(context).dropShadowS2,
            ),
            offset: Offset(
              2.0,
              2.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgColor1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgColor2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(
              computeGradientAlignmentX(valueOrDefault<double>(
                widget!.gradientAngleDegrees,
                270.0,
              )),
              computeGradientAlignmentY(valueOrDefault<double>(
                widget!.gradientAngleDegrees,
                270.0,
              ))),
          end: AlignmentDirectional(
              -1 *
                  computeGradientAlignmentX(valueOrDefault<double>(
                    widget!.gradientAngleDegrees,
                    270.0,
                  )),
              -1 *
                  computeGradientAlignmentY(valueOrDefault<double>(
                    widget!.gradientAngleDegrees,
                    270.0,
                  ))),
        ),
        borderRadius: BorderRadius.circular(70.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
            valueOrDefault<double>(
              widget!.xPadding,
              0.0,
            ),
            valueOrDefault<double>(
              widget!.yPadding,
              0.0,
            ),
            valueOrDefault<double>(
              widget!.xPadding,
              0.0,
            ),
            valueOrDefault<double>(
              widget!.yPadding,
              0.0,
            )),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              valueOrDefault<String>(
                widget!.label,
                '--',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: valueOrDefault<Color>(
                      widget!.fontcolor,
                      Colors.white,
                    ),
                    fontSize: widget!.fontsize,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.normal,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

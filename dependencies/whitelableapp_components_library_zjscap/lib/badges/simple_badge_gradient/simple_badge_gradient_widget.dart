import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'simple_badge_gradient_model.dart';
export 'simple_badge_gradient_model.dart';

class SimpleBadgeGradientWidget extends StatefulWidget {
  const SimpleBadgeGradientWidget({
    super.key,
    required this.bgcolor1,
    required this.fontcolor,
    required this.fontsize,
    required this.xPadding,
    required this.yPadding,
    this.icon,
    required this.label,
    bool? showIcon,
    this.bgcolor2,
  }) : this.showIcon = showIcon ?? false;

  final Color? bgcolor1;
  final Color? fontcolor;
  final double? fontsize;
  final double? xPadding;
  final double? yPadding;
  final Widget? icon;
  final String? label;
  final bool showIcon;
  final Color? bgcolor2;

  @override
  State<SimpleBadgeGradientWidget> createState() =>
      _SimpleBadgeGradientWidgetState();
}

class _SimpleBadgeGradientWidgetState extends State<SimpleBadgeGradientWidget> {
  late SimpleBadgeGradientModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SimpleBadgeGradientModel());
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
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgcolor1,
              FlutterFlowTheme.of(context).buttonPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgcolor2,
              FlutterFlowTheme.of(context).buttonPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(50.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
            valueOrDefault<double>(
              widget!.xPadding,
              16.0,
            ),
            valueOrDefault<double>(
              widget!.yPadding,
              6.0,
            ),
            valueOrDefault<double>(
              widget!.xPadding,
              16.0,
            ),
            valueOrDefault<double>(
              widget!.yPadding,
              6.0,
            )),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget!.showIcon == true)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 6.0, 0.0),
                child: widget!.icon!,
              ),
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
                shadows: [
                  Shadow(
                    color: Color(0x19FFFFFF),
                    offset: Offset(0.0, 1.0),
                    blurRadius: 1.0,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

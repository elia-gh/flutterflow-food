import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'simple_badge_model.dart';
export 'simple_badge_model.dart';

class SimpleBadgeWidget extends StatefulWidget {
  const SimpleBadgeWidget({
    super.key,
    required this.bgcolor,
    required this.fontcolor,
    required this.fontsize,
    required this.xPadding,
    required this.yPadding,
    this.icon,
    required this.label,
    bool? showIcon,
  }) : this.showIcon = showIcon ?? false;

  final Color? bgcolor;
  final Color? fontcolor;
  final double? fontsize;
  final double? xPadding;
  final double? yPadding;
  final Widget? icon;
  final String? label;
  final bool showIcon;

  @override
  State<SimpleBadgeWidget> createState() => _SimpleBadgeWidgetState();
}

class _SimpleBadgeWidgetState extends State<SimpleBadgeWidget> {
  late SimpleBadgeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SimpleBadgeModel());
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
        color: valueOrDefault<Color>(
          widget!.bgcolor,
          FlutterFlowTheme.of(context).colorsBlue,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0x33000000),
            offset: Offset(
              0.0,
              2.0,
            ),
          )
        ],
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
                    fontSize: valueOrDefault<double>(
                      widget!.fontsize,
                      14.0,
                    ),
                    letterSpacing: 0.0,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

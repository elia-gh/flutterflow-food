import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dot_badge_dynamic_color_model.dart';
export 'dot_badge_dynamic_color_model.dart';

class DotBadgeDynamicColorWidget extends StatefulWidget {
  const DotBadgeDynamicColorWidget({
    super.key,
    this.text,
    this.buttonColor,
    this.textColor,
    bool? isGradient,
    this.bgGradient1,
    this.bgGradient2,
    this.borderColor,
  }) : this.isGradient = isGradient ?? false;

  final String? text;
  final Color? buttonColor;
  final Color? textColor;
  final bool isGradient;
  final Color? bgGradient1;
  final Color? bgGradient2;
  final Color? borderColor;

  @override
  State<DotBadgeDynamicColorWidget> createState() =>
      _DotBadgeDynamicColorWidgetState();
}

class _DotBadgeDynamicColorWidgetState
    extends State<DotBadgeDynamicColorWidget> {
  late DotBadgeDynamicColorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DotBadgeDynamicColorModel());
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
            color: FlutterFlowTheme.of(context).dropShadowS2,
            offset: Offset(
              2.0,
              2.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.isGradient == true
                  ? FlutterFlowTheme.of(context).bGCardPrimary1
                  : Colors.transparent,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.isGradient == true
                  ? FlutterFlowTheme.of(context).bGCardPrimary2
                  : Colors.transparent,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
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
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 6.0, 16.0, 6.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.circle,
              color: valueOrDefault<Color>(
                widget!.textColor == null
                    ? FlutterFlowTheme.of(context).secondaryBackground
                    : widget!.textColor,
                FlutterFlowTheme.of(context).secondaryBackground,
              ),
              size: 6.0,
            ),
            Text(
              valueOrDefault<String>(
                widget!.text,
                'Default',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: valueOrDefault<Color>(
                      widget!.textColor == null
                          ? FlutterFlowTheme.of(context).secondaryBackground
                          : widget!.textColor,
                      FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                    fontSize: 12.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.normal,
                  ),
            ),
          ].divide(SizedBox(width: 6.0)),
        ),
      ),
    );
  }
}

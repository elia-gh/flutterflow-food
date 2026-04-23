import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dot_style_badge_white_model.dart';
export 'dot_style_badge_white_model.dart';

class DotStyleBadgeWhiteWidget extends StatefulWidget {
  const DotStyleBadgeWhiteWidget({
    super.key,
    this.value,
  });

  final String? value;

  @override
  State<DotStyleBadgeWhiteWidget> createState() =>
      _DotStyleBadgeWhiteWidgetState();
}

class _DotStyleBadgeWhiteWidgetState extends State<DotStyleBadgeWhiteWidget> {
  late DotStyleBadgeWhiteModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DotStyleBadgeWhiteModel());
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
        color: FlutterFlowTheme.of(context).secondaryBackground,
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0xB2C1D0D7),
            offset: Offset(
              1.0,
              1.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        borderRadius: BorderRadius.circular(70.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(8.0, 2.0, 8.0, 2.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.circle,
              color: () {
                if (widget!.value == 'Excellent') {
                  return FlutterFlowTheme.of(context).successText;
                } else if (widget!.value == 'Sometimes') {
                  return FlutterFlowTheme.of(context).warningText;
                } else if (widget!.value == 'Avoid') {
                  return FlutterFlowTheme.of(context).errorText;
                } else if (widget!.value == 'Insight') {
                  return FlutterFlowTheme.of(context).infoSecondary;
                } else {
                  return FlutterFlowTheme.of(context).textSecondary;
                }
              }(),
              size: 6.0,
            ),
            Text(
              valueOrDefault<String>(
                widget!.value,
                'Default',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: () {
                      if (widget!.value == 'Excellent') {
                        return FlutterFlowTheme.of(context).successText;
                      } else if (widget!.value == 'Sometimes') {
                        return FlutterFlowTheme.of(context).warningText;
                      } else if (widget!.value == 'Avoid') {
                        return FlutterFlowTheme.of(context).errorText;
                      } else if (widget!.value == 'Insight') {
                        return FlutterFlowTheme.of(context).infoSecondary;
                      } else {
                        return FlutterFlowTheme.of(context).textSecondary;
                      }
                    }(),
                    fontSize: 12.0,
                    letterSpacing: 0.0,
                  ),
            ),
          ].divide(SizedBox(width: 6.0)),
        ),
      ),
    );
  }
}

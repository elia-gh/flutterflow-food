import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'stats_card_model.dart';
export 'stats_card_model.dart';

class StatsCardWidget extends StatefulWidget {
  const StatsCardWidget({
    super.key,
    required this.borderRadius,
    required this.containerWidth,
    required this.containerBackgroundColor,
    required this.icon,
    required this.cardLabel,
    required this.percentageValue,
    required this.cardSubLabel,
  });

  final double? borderRadius;
  final double? containerWidth;
  final Color? containerBackgroundColor;
  final Widget? icon;
  final String? cardLabel;
  final double? percentageValue;
  final String? cardSubLabel;

  @override
  State<StatsCardWidget> createState() => _StatsCardWidgetState();
}

class _StatsCardWidgetState extends State<StatsCardWidget> {
  late StatsCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatsCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: valueOrDefault<double>(
        widget!.containerWidth,
        166.0,
      ),
      decoration: BoxDecoration(
        color: valueOrDefault<Color>(
          widget!.containerBackgroundColor,
          Color(0xB3FFFFFF),
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 14.0,
            color: Color(0x1A000000),
            offset: Offset(
              0.0,
              4.0,
            ),
          )
        ],
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          12.0,
        )),
        border: Border.all(
          color: Color(0x4DFFFFFF),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 34.0,
                  height: 34.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).gray300,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(5.0),
                    child: Container(
                      width: 24.0,
                      height: 24.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 4.0,
                            color: Color(0x33000000),
                            offset: Offset(
                              2.0,
                              2.0,
                            ),
                          )
                        ],
                        shape: BoxShape.circle,
                      ),
                      child: widget!.icon!,
                    ),
                  ),
                ),
                Text(
                  valueOrDefault<String>(
                    widget!.cardLabel,
                    '--',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        letterSpacing: 0.0,
                      ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${(widget!.percentageValue!).toStringAsFixed(0)}%',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: 32.0,
                          letterSpacing: 0.0,
                        ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.cardSubLabel,
                      '--',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: FlutterFlowTheme.of(context).secondaryText,
                          fontSize: 10.0,
                          letterSpacing: 0.0,
                        ),
                  ),
                ].divide(SizedBox(width: 6.5)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

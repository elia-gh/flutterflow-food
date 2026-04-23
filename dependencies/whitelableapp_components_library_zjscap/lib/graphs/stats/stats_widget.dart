import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'stats_model.dart';
export 'stats_model.dart';

class StatsWidget extends StatefulWidget {
  const StatsWidget({
    super.key,
    required this.containerRadius,
    required this.containerGradientColor1,
    required this.containerGradientColor2,
    required this.valueFontSize,
    required this.labelFontSize,
    required this.column1Value,
    required this.column2Value,
    required this.column3Value,
    required this.colum1Label,
    required this.colum2Label,
    required this.colum3Label,
    bool? showColumn1Buttons,
    required this.containerHeight,
    bool? showColumn1,
    this.column1AddAction,
    this.column1SubtractAction,
  })  : this.showColumn1Buttons = showColumn1Buttons ?? true,
        this.showColumn1 = showColumn1 ?? true;

  final double? containerRadius;
  final Color? containerGradientColor1;
  final Color? containerGradientColor2;
  final double? valueFontSize;
  final double? labelFontSize;
  final String? column1Value;
  final String? column2Value;
  final String? column3Value;
  final String? colum1Label;
  final String? colum2Label;
  final String? colum3Label;
  final bool showColumn1Buttons;
  final double? containerHeight;
  final bool showColumn1;
  final Future Function()? column1AddAction;
  final Future Function()? column1SubtractAction;

  @override
  State<StatsWidget> createState() => _StatsWidgetState();
}

class _StatsWidgetState extends State<StatsWidget> {
  late StatsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatsModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.column1value = int.parse((widget!.column1Value!));
      safeSetState(() {});
    });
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
        100.0,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).statCardTop,
            FlutterFlowTheme.of(context).statCardBottom
          ],
          stops: [0.0, 0.5],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          0.0,
        )),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 4.0, 16.0, 4.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            if (widget!.showColumn1 == true)
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (widget!.showColumn1Buttons)
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              if (widget!.column1Value == '1') {
                                return;
                              }

                              await widget.column1SubtractAction?.call();
                              return;
                            },
                            child: Container(
                              width: 12.0,
                              height: 12.0,
                              decoration: BoxDecoration(),
                              child: Stack(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                children: [
                                  Container(
                                    width: 12.0,
                                    height: 1.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .iconPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        Text(
                          valueOrDefault<String>(
                            widget!.column1Value,
                            '0',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    fontSize: valueOrDefault<double>(
                                      widget!.valueFontSize,
                                      32.0,
                                    ),
                                    letterSpacing: 0.0,
                                  ),
                        ),
                        if (widget!.showColumn1Buttons)
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              await widget.column1AddAction?.call();
                            },
                            child: Container(
                              width: 12.0,
                              height: 12.0,
                              decoration: BoxDecoration(),
                              child: Stack(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                children: [
                                  Container(
                                    width: 12.0,
                                    height: 1.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .iconPrimary,
                                    ),
                                  ),
                                  Container(
                                    width: 1.0,
                                    height: 12.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .iconPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ].divide(SizedBox(width: 12.0)),
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget!.colum1Label,
                        '--',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).secondaryText,
                            fontSize: valueOrDefault<double>(
                              widget!.labelFontSize,
                              14.0,
                            ),
                            letterSpacing: 0.0,
                          ),
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
              ),
            if (widget!.showColumn1 == true)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    SizedBox(
                      height: 100.0,
                      child: VerticalDivider(
                        width: 1.0,
                        thickness: 1.0,
                        color: FlutterFlowTheme.of(context).strokeSecondary,
                      ),
                    ),
                    SizedBox(
                      height: 100.0,
                      child: VerticalDivider(
                        width: 1.0,
                        thickness: 1.0,
                        color: FlutterFlowTheme.of(context).dropShadowS2,
                      ),
                    ),
                  ],
                ),
              ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    valueOrDefault<String>(
                      widget!.column2Value,
                      '0',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: valueOrDefault<double>(
                            widget!.valueFontSize,
                            32.0,
                          ),
                          letterSpacing: 0.0,
                        ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.colum2Label,
                      '--',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: FlutterFlowTheme.of(context).secondaryText,
                          fontSize: valueOrDefault<double>(
                            widget!.labelFontSize,
                            14.0,
                          ),
                          letterSpacing: 0.0,
                        ),
                  ),
                ].divide(SizedBox(height: 4.0)),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  SizedBox(
                    height: 100.0,
                    child: VerticalDivider(
                      width: 1.0,
                      thickness: 1.0,
                      color: FlutterFlowTheme.of(context).strokeSecondary,
                    ),
                  ),
                  SizedBox(
                    height: 100.0,
                    child: VerticalDivider(
                      width: 1.0,
                      thickness: 1.0,
                      color: FlutterFlowTheme.of(context).dropShadowS2,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    valueOrDefault<String>(
                      widget!.column3Value,
                      '0',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: valueOrDefault<double>(
                            widget!.valueFontSize,
                            32.0,
                          ),
                          letterSpacing: 0.0,
                        ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.colum3Label,
                      '--',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: FlutterFlowTheme.of(context).secondaryText,
                          fontSize: valueOrDefault<double>(
                            widget!.labelFontSize,
                            14.0,
                          ),
                          letterSpacing: 0.0,
                        ),
                  ),
                ].divide(SizedBox(height: 4.0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

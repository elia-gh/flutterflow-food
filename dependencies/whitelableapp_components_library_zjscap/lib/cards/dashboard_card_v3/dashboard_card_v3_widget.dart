import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dashboard_card_v3_model.dart';
export 'dashboard_card_v3_model.dart';

class DashboardCardV3Widget extends StatefulWidget {
  const DashboardCardV3Widget({
    super.key,
    this.borderRadius,
    this.icon,
    this.label,
    this.sublabel,
    this.labelcolor,
    this.sublabelcolor,
    this.containerbgcolor,
    this.containerbordercolor,
    this.borderthickness,
    this.innderpadding,
    this.isSublabelVisible,
    this.cardGradientColor1,
    this.cardGradientColor2,
    bool? showLabel,
  }) : this.showLabel = showLabel ?? false;

  final double? borderRadius;
  final Widget? icon;
  final String? label;
  final String? sublabel;
  final Color? labelcolor;
  final Color? sublabelcolor;
  final Color? containerbgcolor;
  final Color? containerbordercolor;
  final double? borderthickness;
  final double? innderpadding;
  final bool? isSublabelVisible;
  final Color? cardGradientColor1;
  final Color? cardGradientColor2;
  final bool showLabel;

  @override
  State<DashboardCardV3Widget> createState() => _DashboardCardV3WidgetState();
}

class _DashboardCardV3WidgetState extends State<DashboardCardV3Widget> {
  late DashboardCardV3Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DashboardCardV3Model());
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
            color: FlutterFlowTheme.of(context).dropShadowS2,
            offset: Offset(
              2.0,
              2.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          18.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerbordercolor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: valueOrDefault<double>(
            widget!.borderthickness,
            2.0,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.innderpadding,
          8.0,
        )),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FlutterFlowTheme.of(context).bGCardPrimary1,
                FlutterFlowTheme.of(context).bGCardPrimary2
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(-1.0, 0.0),
              end: AlignmentDirectional(1.0, 0),
            ),
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              valueOrDefault<double>(
                    widget!.borderRadius,
                    12.0,
                  ) -
                  (widget!.innderpadding!),
              10.0,
            )),
            border: Border.all(
              color: FlutterFlowTheme.of(context).strokePrimary,
              width: 2.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 28.0,
                  height: 28.0,
                  child: Stack(
                    children: [
                      Container(
                        width: 28.0,
                        height: 28.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: FlutterFlowTheme.of(context)
                                .strokeButtonSecondary,
                            width: 1.0,
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(1.0),
                          child: Container(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 0.0,
                                  color:
                                      FlutterFlowTheme.of(context).dropShadowXs,
                                  offset: Offset(
                                    0.47,
                                    0.47,
                                  ),
                                  spreadRadius: 0.0,
                                )
                              ],
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context)
                                      .bGPopupGradientTop,
                                  FlutterFlowTheme.of(context)
                                      .bGPopupGradientBottom
                                ],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                              shape: BoxShape.circle,
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: widget!.icon!,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget!.showLabel)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 8.0, 0.0, 0.0),
                          child: Text(
                            valueOrDefault<String>(
                              widget!.label,
                              '--',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.labelcolor,
                                    FlutterFlowTheme.of(context).badgeGreen,
                                  ),
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                        ),
                      if (widget!.isSublabelVisible ?? true)
                        Text(
                          valueOrDefault<String>(
                            widget!.sublabel,
                            '--',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: valueOrDefault<Color>(
                                  widget!.sublabelcolor,
                                  FlutterFlowTheme.of(context).secondaryText,
                                ),
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                    ].divide(SizedBox(height: 4.0)),
                  ),
                ),
              ].divide(SizedBox(width: 10.0)),
            ),
          ),
        ),
      ),
    );
  }
}

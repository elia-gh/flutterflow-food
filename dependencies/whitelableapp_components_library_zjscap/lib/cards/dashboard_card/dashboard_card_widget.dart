import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dashboard_card_model.dart';
export 'dashboard_card_model.dart';

class DashboardCardWidget extends StatefulWidget {
  const DashboardCardWidget({
    super.key,
    required this.borderRadius,
    required this.icon,
    required this.label,
    required this.sublabel,
    required this.labelcolor,
    required this.sublabelcolor,
    required this.containerbgcolor,
    required this.containerbordercolor,
    required this.innerBgGradient1,
    required this.innerBgGradient2,
    required this.borderthickness,
    required this.innderpadding,
    this.iconYAxisAlignment,
    this.outerBgGradient1,
    this.outerBgGradient2,
  });

  final double? borderRadius;
  final Widget? icon;
  final String? label;
  final String? sublabel;
  final Color? labelcolor;
  final Color? sublabelcolor;
  final Color? containerbgcolor;
  final Color? containerbordercolor;
  final Color? innerBgGradient1;
  final Color? innerBgGradient2;
  final double? borderthickness;
  final double? innderpadding;
  final double? iconYAxisAlignment;
  final Color? outerBgGradient1;
  final Color? outerBgGradient2;

  @override
  State<DashboardCardWidget> createState() => _DashboardCardWidgetState();
}

class _DashboardCardWidgetState extends State<DashboardCardWidget> {
  late DashboardCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DashboardCardModel());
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
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.outerBgGradient1,
              FlutterFlowTheme.of(context).bgGradientframeTop100,
            ),
            valueOrDefault<Color>(
              widget!.outerBgGradient2,
              FlutterFlowTheme.of(context).bgGradientframeBottom100,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          18.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerbordercolor,
            FlutterFlowTheme.of(context).strokeSecondary,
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
          width: 100.0,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                valueOrDefault<Color>(
                  widget!.innerBgGradient1,
                  Colors.transparent,
                ),
                valueOrDefault<Color>(
                  widget!.innerBgGradient2,
                  Colors.transparent,
                )
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(-1.0, -0.87),
              end: AlignmentDirectional(1.0, 0.87),
            ),
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              (widget!.borderRadius!) - (widget!.innderpadding!),
              10.0,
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
            padding: EdgeInsets.all(16.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: AlignmentDirectional(
                      0.0,
                      valueOrDefault<double>(
                        widget!.iconYAxisAlignment,
                        0.0,
                      )),
                  child: Container(
                    width: 34.0,
                    height: 34.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color:
                            FlutterFlowTheme.of(context).strokeButtonSecondary,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(2.0),
                      child: Container(
                        width: 24.0,
                        height: 24.0,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 0.0,
                              color: FlutterFlowTheme.of(context).dropShadowXs,
                              offset: Offset(
                                0.0,
                                1.0,
                              ),
                            )
                          ],
                          gradient: LinearGradient(
                            colors: [
                              FlutterFlowTheme.of(context).bGPopupGradientTop,
                              FlutterFlowTheme.of(context).bGPopupGradientBottom
                            ],
                            stops: [0.0, 1.0],
                            begin: AlignmentDirectional(-0.64, 1.0),
                            end: AlignmentDirectional(0.64, -1.0),
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: widget!.icon!,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                        child: Text(
                          valueOrDefault<String>(
                            widget!.label,
                            '--',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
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
                      Text(
                        valueOrDefault<String>(
                          widget!.sublabel,
                          '--',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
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

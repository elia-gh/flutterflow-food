import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dashboard_card_v2_model.dart';
export 'dashboard_card_v2_model.dart';

class DashboardCardV2Widget extends StatefulWidget {
  const DashboardCardV2Widget({
    super.key,
    this.containerRadius,
    this.containerColor,
    this.label,
    this.labelSize,
    this.labelColor,
    this.subtext,
    this.subtextColor,
    this.subtextSize,
    this.cardIcon,
    this.rightIcon,
    this.innerPadding,
  });

  final double? containerRadius;
  final Color? containerColor;
  final String? label;
  final double? labelSize;
  final Color? labelColor;
  final String? subtext;
  final Color? subtextColor;
  final double? subtextSize;
  final Widget? cardIcon;
  final Widget? rightIcon;
  final double? innerPadding;

  @override
  State<DashboardCardV2Widget> createState() => _DashboardCardV2WidgetState();
}

class _DashboardCardV2WidgetState extends State<DashboardCardV2Widget> {
  late DashboardCardV2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DashboardCardV2Model());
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
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.innerPadding,
          16.0,
        )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48.0,
                  height: 48.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokePrimary,
                      width: 1.0,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).iconButtonBG,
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
                        shape: BoxShape.circle,
                      ),
                      child: widget!.cardIcon!,
                    ),
                  ),
                ),
                if (widget!.rightIcon != null)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                    child: widget!.rightIcon!,
                  ),
              ],
            ),
            if (widget!.label != null && widget!.label != '')
              Align(
                alignment: AlignmentDirectional(-1.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                  child: Text(
                    valueOrDefault<String>(
                      widget!.label,
                      'Cardio',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: valueOrDefault<Color>(
                            widget!.labelColor,
                            FlutterFlowTheme.of(context).textPrimary,
                          ),
                          fontSize: valueOrDefault<double>(
                            widget!.labelSize,
                            18.0,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              ),
            if (widget!.subtext != null && widget!.subtext != '')
              Align(
                alignment: AlignmentDirectional(-1.0, 0.0),
                child: Text(
                  valueOrDefault<String>(
                    widget!.subtext,
                    'Description  goes here',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.subtextColor,
                          FlutterFlowTheme.of(context).textSecondary,
                        ),
                        fontSize: valueOrDefault<double>(
                          widget!.subtextSize,
                          12.0,
                        ),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

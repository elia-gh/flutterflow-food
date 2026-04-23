import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_dashboard_tile_whitelabel_copy_model.dart';
export 'food_dashboard_tile_whitelabel_copy_model.dart';

class FoodDashboardTileWhitelabelCopyWidget extends StatefulWidget {
  const FoodDashboardTileWhitelabelCopyWidget({
    super.key,
    this.icon,
    this.label,
    this.height,
    this.width,
    this.containerBorderColor,
    this.containerColor1,
    this.containerColor2,
    this.buttonBorderColor,
    this.buttonColor1,
    this.buttonColor2,
    this.containerGradientDegrees,
    this.labelColor,
  });

  final Widget? icon;
  final String? label;
  final double? height;
  final double? width;
  final Color? containerBorderColor;
  final Color? containerColor1;
  final Color? containerColor2;
  final Color? buttonBorderColor;
  final Color? buttonColor1;
  final Color? buttonColor2;
  final double? containerGradientDegrees;
  final Color? labelColor;

  @override
  State<FoodDashboardTileWhitelabelCopyWidget> createState() =>
      _FoodDashboardTileWhitelabelCopyWidgetState();
}

class _FoodDashboardTileWhitelabelCopyWidgetState
    extends State<FoodDashboardTileWhitelabelCopyWidget> {
  late FoodDashboardTileWhitelabelCopyModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDashboardTileWhitelabelCopyModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget!.width,
      height: widget!.height,
      constraints: BoxConstraints(
        minHeight: 66.0,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.containerColor1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.containerColor2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(
              computeGradientAlignmentX(valueOrDefault<double>(
                widget!.containerGradientDegrees,
                270.0,
              )),
              computeGradientAlignmentY(valueOrDefault<double>(
                widget!.containerGradientDegrees,
                270.0,
              ))),
          end: AlignmentDirectional(
              -1 *
                  computeGradientAlignmentX(valueOrDefault<double>(
                    widget!.containerGradientDegrees,
                    270.0,
                  )),
              -1 *
                  computeGradientAlignmentY(valueOrDefault<double>(
                    widget!.containerGradientDegrees,
                    270.0,
                  ))),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerBorderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 16.0, 16.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: valueOrDefault<Color>(
                        widget!.buttonBorderColor,
                        FlutterFlowTheme.of(context).strokeButtonSecondary,
                      ),
                      width: 1.0,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Container(
                      width: 24.0,
                      height: 24.0,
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
                        gradient: LinearGradient(
                          colors: [
                            valueOrDefault<Color>(
                              widget!.buttonColor1,
                              FlutterFlowTheme.of(context).bGPopupGradientTop,
                            ),
                            valueOrDefault<Color>(
                              widget!.containerColor2,
                              FlutterFlowTheme.of(context)
                                  .bGPopupGradientBottom,
                            )
                          ],
                          stops: [0.0, 1.0],
                          begin: AlignmentDirectional(0.0, -1.0),
                          end: AlignmentDirectional(0, 1.0),
                        ),
                        shape: BoxShape.circle,
                      ),
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: widget!.icon!,
                    ),
                  ),
                ),
                Container(
                  width: 100.0,
                  decoration: BoxDecoration(),
                  child: Text(
                    valueOrDefault<String>(
                      widget!.label,
                      'Food Guide',
                    ).maybeHandleOverflow(
                      maxChars: 20,
                      replacement: '…',
                    ),
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: valueOrDefault<Color>(
                            widget!.labelColor,
                            FlutterFlowTheme.of(context).textPrimary,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              ].divide(SizedBox(height: 12.0)),
            ),
          ].divide(SizedBox(height: 4.0)),
        ),
      ),
    );
  }
}

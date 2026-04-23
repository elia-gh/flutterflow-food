import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_dashboard_list_tile_model.dart';
export 'food_dashboard_list_tile_model.dart';

class FoodDashboardListTileWidget extends StatefulWidget {
  const FoodDashboardListTileWidget({
    super.key,
    this.trailingIcon,
    this.label,
    this.height,
    this.width,
    this.containerBorderColor,
    this.containerColor1,
    this.containerColor2,
    this.containerGradientDegrees,
    this.listLabel1,
    this.listLabel2,
    this.listLabel3,
    this.listBulletColor1,
    this.listBulletColor2,
    this.listBulletColor3,
  });

  final Widget? trailingIcon;
  final String? label;
  final double? height;
  final double? width;
  final Color? containerBorderColor;
  final Color? containerColor1;
  final Color? containerColor2;
  final double? containerGradientDegrees;
  final String? listLabel1;
  final String? listLabel2;
  final String? listLabel3;
  final Color? listBulletColor1;
  final Color? listBulletColor2;
  final Color? listBulletColor3;

  @override
  State<FoodDashboardListTileWidget> createState() =>
      _FoodDashboardListTileWidgetState();
}

class _FoodDashboardListTileWidgetState
    extends State<FoodDashboardListTileWidget> {
  late FoodDashboardListTileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDashboardListTileModel());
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
        padding: EdgeInsetsDirectional.fromSTEB(8.0, 16.0, 8.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  valueOrDefault<String>(
                    widget!.label,
                    '[title]',
                  ).maybeHandleOverflow(
                    maxChars: 20,
                    replacement: '…',
                  ),
                  textAlign: TextAlign.start,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                        lineHeight: 1.5,
                      ),
                ),
                widget!.trailingIcon!,
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
              child: Container(
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: 8.0,
                          height: 8.0,
                          decoration: BoxDecoration(
                            color: valueOrDefault<Color>(
                              widget!.listBulletColor1,
                              FlutterFlowTheme.of(context).green300,
                            ),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Text(
                          valueOrDefault<String>(
                            widget!.listLabel1,
                            'Avocado',
                          ).maybeHandleOverflow(
                            maxChars: 15,
                            replacement: '…',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: 8.0,
                          height: 8.0,
                          decoration: BoxDecoration(
                            color: valueOrDefault<Color>(
                              widget!.listBulletColor2,
                              FlutterFlowTheme.of(context).amber300,
                            ),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Text(
                          valueOrDefault<String>(
                            widget!.listLabel2,
                            'Zucchini Noodles with Vegan Kale Pesto',
                          ).maybeHandleOverflow(
                            maxChars: 15,
                            replacement: '…',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          width: 8.0,
                          height: 8.0,
                          decoration: BoxDecoration(
                            color: valueOrDefault<Color>(
                              widget!.listBulletColor3,
                              FlutterFlowTheme.of(context).green300,
                            ),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Text(
                          valueOrDefault<String>(
                            widget!.listLabel3,
                            'Avocado',
                          ).maybeHandleOverflow(
                            maxChars: 15,
                            replacement: '…',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                  ].divide(SizedBox(height: 8.0)),
                ),
              ),
            ),
          ].divide(SizedBox(height: 8.0)),
        ),
      ),
    );
  }
}

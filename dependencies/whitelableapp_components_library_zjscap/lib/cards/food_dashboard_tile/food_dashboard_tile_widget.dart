import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_dashboard_tile_model.dart';
export 'food_dashboard_tile_model.dart';

class FoodDashboardTileWidget extends StatefulWidget {
  const FoodDashboardTileWidget({
    super.key,
    this.icon,
    this.title,
    this.height,
    this.width,
    this.containerBorderColor,
    this.containerColor1,
    this.containerColor2,
    this.containerGradientDegrees,
    this.buttonColor,
    this.buttonBorderColor,
    this.bottomWidget,
    this.rightIcon,
    this.rightIconAction,
    this.shadowColor2,
    this.shadowColor1,
    int? maxChar,
    int? maxLines,
  })  : this.maxChar = maxChar ?? 10,
        this.maxLines = maxLines ?? 1;

  final Widget? icon;
  final String? title;
  final double? height;
  final double? width;
  final Color? containerBorderColor;
  final Color? containerColor1;
  final Color? containerColor2;
  final double? containerGradientDegrees;
  final Color? buttonColor;
  final Color? buttonBorderColor;
  final Widget Function()? bottomWidget;
  final Widget? rightIcon;
  final Future Function()? rightIconAction;
  final Color? shadowColor2;
  final Color? shadowColor1;
  final int maxChar;
  final int maxLines;

  @override
  State<FoodDashboardTileWidget> createState() =>
      _FoodDashboardTileWidgetState();
}

class _FoodDashboardTileWidgetState extends State<FoodDashboardTileWidget> {
  late FoodDashboardTileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDashboardTileModel());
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
        color: Colors.transparent,
        boxShadow: [
          BoxShadow(
            blurRadius: 20.0,
            color: valueOrDefault<Color>(
              widget!.shadowColor1,
              Color(0x7F000000),
            ),
            offset: Offset(
              10.0,
              10.0,
            ),
          )
        ],
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: Colors.transparent,
          width: 2.0,
        ),
      ),
      child: Container(
        width: widget!.width,
        height: widget!.height,
        constraints: BoxConstraints(
          minHeight: 66.0,
        ),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 16.0,
              color: valueOrDefault<Color>(
                widget!.shadowColor2,
                Color(0x405D3D2F),
              ),
              offset: Offset(
                -8.0,
                -8.0,
              ),
            )
          ],
          gradient: LinearGradient(
            colors: [
              valueOrDefault<Color>(
                widget!.containerColor1,
                Color(0xFF282522),
              ),
              valueOrDefault<Color>(
                widget!.containerColor2,
                Color(0x801E0E09),
              )
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(
                computeGradientAlignmentX(valueOrDefault<double>(
                  widget!.containerGradientDegrees,
                  300.0,
                )),
                computeGradientAlignmentY(valueOrDefault<double>(
                  widget!.containerGradientDegrees,
                  300.0,
                ))),
            end: AlignmentDirectional(
                -1 *
                    computeGradientAlignmentX(valueOrDefault<double>(
                      widget!.containerGradientDegrees,
                      300.0,
                    )),
                -1 *
                    computeGradientAlignmentY(valueOrDefault<double>(
                      widget!.containerGradientDegrees,
                      300.0,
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 34.0,
                          height: 34.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: valueOrDefault<Color>(
                                widget!.buttonBorderColor,
                                Color(0x1AFFFFFF),
                              ),
                              width: 1.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(4.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: valueOrDefault<Color>(
                                  widget!.buttonColor,
                                  FlutterFlowTheme.of(context)
                                      .foodBgGradientPopupTop,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 8.0,
                                    color: Color(0x4D000000),
                                    offset: Offset(
                                      2.0,
                                      2.0,
                                    ),
                                    spreadRadius: 0.0,
                                  )
                                ],
                                shape: BoxShape.circle,
                              ),
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: widget!.icon!,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            width: 100.0,
                            decoration: BoxDecoration(),
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Text(
                              valueOrDefault<String>(
                                widget!.title,
                                '[title]',
                              ).maybeHandleOverflow(
                                maxChars: widget!.maxChar,
                                replacement: '…',
                              ),
                              textAlign: TextAlign.start,
                              maxLines: valueOrDefault<int>(
                                widget!.maxLines,
                                1,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 14.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ].divide(SizedBox(width: 4.0)),
                    ),
                  ),
                  if (widget!.rightIcon != null)
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        await widget.rightIconAction?.call();
                      },
                      child: widget!.rightIcon!,
                    ),
                ].divide(SizedBox(width: 4.0)),
              ),
              if (widget!.bottomWidget != null)
                Stack(
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Builder(builder: (_) {
                            return widget.bottomWidget != null
                                ? widget.bottomWidget!()
                                : SizedBox.shrink();
                          }),
                        ),
                      ],
                    ),
                  ],
                ),
            ].divide(SizedBox(height: 4.0)),
          ),
        ),
      ),
    );
  }
}

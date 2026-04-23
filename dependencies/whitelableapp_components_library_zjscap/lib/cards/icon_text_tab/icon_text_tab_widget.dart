import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'icon_text_tab_model.dart';
export 'icon_text_tab_model.dart';

class IconTextTabWidget extends StatefulWidget {
  const IconTextTabWidget({
    super.key,
    double? borderRadius,
    this.icon,
    this.label,
    Color? labelcolor,
    Color? containerbgcolor,
    Color? containerbordercolor,
    double? innerPadding,
    this.innerBorderRadius,
    this.rightIcon,
    this.labelSize,
    this.containerDiameter,
    this.borderDiameter,
    this.px,
    this.py,
    this.outerRadius,
    this.outerBorderColor,
    this.outerPadding,
    this.outerBorderWidth,
    bool? noIcon,
    bool? hasNoOuterBorder,
    this.containerBgColor2,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.containerbgcolor = containerbgcolor ?? Colors.white,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.innerPadding = innerPadding ?? 8.0,
        this.noIcon = noIcon ?? false,
        this.hasNoOuterBorder = hasNoOuterBorder ?? false;

  final double borderRadius;
  final Widget? icon;
  final String? label;
  final Color labelcolor;
  final Color containerbgcolor;
  final Color containerbordercolor;
  final double innerPadding;
  final double? innerBorderRadius;
  final Widget? rightIcon;
  final double? labelSize;
  final double? containerDiameter;
  final double? borderDiameter;
  final double? px;
  final double? py;
  final double? outerRadius;
  final Color? outerBorderColor;
  final double? outerPadding;
  final double? outerBorderWidth;
  final bool noIcon;
  final bool hasNoOuterBorder;
  final Color? containerBgColor2;

  @override
  State<IconTextTabWidget> createState() => _IconTextTabWidgetState();
}

class _IconTextTabWidgetState extends State<IconTextTabWidget> {
  late IconTextTabModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => IconTextTabModel());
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
        color: FlutterFlowTheme.of(context).bGSubcardPrimary,
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.outerRadius,
          18.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.outerBorderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: valueOrDefault<double>(
            widget!.outerBorderWidth,
            0.0,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.hasNoOuterBorder
              ? 0.0
              : valueOrDefault<double>(
                  widget!.outerPadding,
                  8.0,
                ),
          0.0,
        )),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                valueOrDefault<Color>(
                  widget!.containerbgcolor,
                  FlutterFlowTheme.of(context).bGCardPrimary1,
                ),
                valueOrDefault<Color>(
                  widget!.containerBgColor2,
                  FlutterFlowTheme.of(context).bGCardPrimary2,
                )
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(-1.0, 0.0),
              end: AlignmentDirectional(1.0, 0),
            ),
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              widget!.innerBorderRadius,
              16.0,
            )),
            border: Border.all(
              color: valueOrDefault<Color>(
                widget!.containerbordercolor,
                FlutterFlowTheme.of(context).strokePrimary,
              ),
              width: 2.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
                valueOrDefault<double>(
                  widget!.px,
                  0.0,
                ),
                valueOrDefault<double>(
                  widget!.py,
                  0.0,
                ),
                valueOrDefault<double>(
                  widget!.px,
                  0.0,
                ),
                valueOrDefault<double>(
                  widget!.py,
                  0.0,
                )),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: widget!.borderDiameter,
                  height: widget!.borderDiameter,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokeTertiary,
                      width: 1.0,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(5.0),
                    child: Container(
                      width: widget!.containerDiameter,
                      height: widget!.containerDiameter,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 4.0,
                            color: FlutterFlowTheme.of(context).dropShadowXs,
                            offset: Offset(
                              2.0,
                              2.0,
                            ),
                          )
                        ],
                        gradient: LinearGradient(
                          colors: [
                            FlutterFlowTheme.of(context).bGPopupGradientTop,
                            FlutterFlowTheme.of(context).bGPopupGradientBottom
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
                Expanded(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          valueOrDefault<String>(
                            widget!.label,
                            'Useful Tips',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.labelcolor,
                                      FlutterFlowTheme.of(context).textPrimary,
                                    ),
                                    fontSize: widget!.labelSize,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                      ),
                      if (!widget!.noIcon) widget!.rightIcon!,
                    ],
                  ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ),
        ),
      ),
    );
  }
}

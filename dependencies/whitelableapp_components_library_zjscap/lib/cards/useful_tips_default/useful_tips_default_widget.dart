import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'useful_tips_default_model.dart';
export 'useful_tips_default_model.dart';

class UsefulTipsDefaultWidget extends StatefulWidget {
  const UsefulTipsDefaultWidget({
    super.key,
    double? borderRadius,
    this.icon,
    this.label,
    this.sublabel,
    Color? labelcolor,
    Color? sublabelcolor,
    Color? containerbgcolorleft,
    Color? containerbordercolor,
    double? innerPadding,
    this.innerBorderRadius,
    bool? hideLabel,
    this.iconContainerSize,
    this.innerCirclePadding,
    this.containerbgcolorright,
    Color? buttonBorderColor,
    this.buttonGradientColorLeft,
    this.buttonGradientColorRight,
    this.containerBorderColor,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.sublabelcolor = sublabelcolor ?? const Color(0xFF607495),
        this.containerbgcolorleft = containerbgcolorleft ?? Colors.white,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.innerPadding = innerPadding ?? 8.0,
        this.hideLabel = hideLabel ?? true,
        this.buttonBorderColor = buttonBorderColor ?? const Color(0x1AFFFFFF);

  final double borderRadius;
  final Widget? icon;
  final String? label;
  final String? sublabel;
  final Color labelcolor;
  final Color sublabelcolor;
  final Color containerbgcolorleft;
  final Color containerbordercolor;
  final double innerPadding;
  final double? innerBorderRadius;
  final bool hideLabel;
  final double? iconContainerSize;
  final double? innerCirclePadding;
  final Color? containerbgcolorright;
  final Color buttonBorderColor;
  final Color? buttonGradientColorLeft;
  final Color? buttonGradientColorRight;
  final Color? containerBorderColor;

  @override
  State<UsefulTipsDefaultWidget> createState() =>
      _UsefulTipsDefaultWidgetState();
}

class _UsefulTipsDefaultWidgetState extends State<UsefulTipsDefaultWidget> {
  late UsefulTipsDefaultModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UsefulTipsDefaultModel());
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
          widget!.borderRadius,
          16.0,
        )),
        shape: BoxShape.rectangle,
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerBorderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.innerPadding,
          6.0,
        )),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                valueOrDefault<Color>(
                  widget!.containerbgcolorleft,
                  FlutterFlowTheme.of(context).bGCardPrimary1,
                ),
                valueOrDefault<Color>(
                  widget!.containerbgcolorright,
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
              color: FlutterFlowTheme.of(context).strokePrimary,
              width: 2.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: valueOrDefault<double>(
                        widget!.iconContainerSize,
                        48.0,
                      ),
                      height: valueOrDefault<double>(
                        widget!.iconContainerSize,
                        48.0,
                      ),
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
                        padding: EdgeInsets.all(valueOrDefault<double>(
                          widget!.innerCirclePadding,
                          5.0,
                        )),
                        child: Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 0.0,
                                color:
                                    FlutterFlowTheme.of(context).dropShadowXs,
                                offset: Offset(
                                  0.0,
                                  1.0,
                                ),
                                spreadRadius: 0.0,
                              )
                            ],
                            gradient: LinearGradient(
                              colors: [
                                valueOrDefault<Color>(
                                  widget!.buttonGradientColorLeft,
                                  FlutterFlowTheme.of(context)
                                      .bGPopupGradientTop,
                                ),
                                valueOrDefault<Color>(
                                  widget!.buttonGradientColorRight,
                                  FlutterFlowTheme.of(context)
                                      .bGPopupGradientBottom,
                                )
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.transparent,
                            ),
                          ),
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: widget!.icon!,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!valueOrDefault<bool>(
                            widget!.hideLabel,
                            true,
                          ))
                            Text(
                              valueOrDefault<String>(
                                widget!.label,
                                'Useful Tips',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.labelcolor,
                                      FlutterFlowTheme.of(context).textPrimary,
                                    ),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          Text(
                            valueOrDefault<String>(
                              widget!.sublabel,
                              'Leftover bits from chopped vegetables and fruits are great to add to smoothies to prevent wasting food.',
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}

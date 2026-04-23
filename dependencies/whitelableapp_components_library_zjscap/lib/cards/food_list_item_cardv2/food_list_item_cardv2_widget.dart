import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_list_item_cardv2_model.dart';
export 'food_list_item_cardv2_model.dart';

class FoodListItemCardv2Widget extends StatefulWidget {
  const FoodListItemCardv2Widget({
    super.key,
    this.icon,
    this.label,
    this.sublabel,
    Color? labelcolor,
    Color? sublabelcolor,
    bool? isHideIcon,
    this.labelFontSize,
    this.subLabelFontSize,
    double? iconDiameter,
    double? borderRadius,
    Color? containerbordercolor,
    Color? containerbgcolor,
  })  : this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.sublabelcolor = sublabelcolor ?? const Color(0xFF607495),
        this.isHideIcon = isHideIcon ?? false,
        this.iconDiameter = iconDiameter ?? 40.0,
        this.borderRadius = borderRadius ?? 18.0,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.containerbgcolor = containerbgcolor ?? Colors.white;

  final Widget? icon;
  final String? label;
  final String? sublabel;
  final Color labelcolor;
  final Color sublabelcolor;
  final bool isHideIcon;
  final double? labelFontSize;
  final double? subLabelFontSize;
  final double iconDiameter;
  final double borderRadius;
  final Color containerbordercolor;
  final Color containerbgcolor;

  @override
  State<FoodListItemCardv2Widget> createState() =>
      _FoodListItemCardv2WidgetState();
}

class _FoodListItemCardv2WidgetState extends State<FoodListItemCardv2Widget> {
  late FoodListItemCardv2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodListItemCardv2Model());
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
        color: valueOrDefault<Color>(
          widget!.containerbgcolor,
          FlutterFlowTheme.of(context).bGCardPrimary1,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 16.0,
            color: FlutterFlowTheme.of(context).dropShadowM,
            offset: Offset(
              4.0,
              4.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          12.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerbordercolor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: valueOrDefault<double>(
                      widget!.iconDiameter,
                      34.0,
                    ),
                    height: valueOrDefault<double>(
                      widget!.iconDiameter,
                      34.0,
                    ),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color:
                            FlutterFlowTheme.of(context).strokeButtonSecondary,
                        width: 1.0,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(2.0),
                      child: Container(
                        width: 30.0,
                        height: 30.0,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 1.89,
                              color: FlutterFlowTheme.of(context).dropShadowS2,
                              offset: Offset(
                                0.94,
                                0.94,
                              ),
                              spreadRadius: 0.0,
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
                        child: widget!.icon!,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget!.label,
                            '-',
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
                                    fontSize: valueOrDefault<double>(
                                      widget!.labelFontSize,
                                      16.0,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    lineHeight: 1.5,
                                  ),
                        ),
                        Text(
                          valueOrDefault<String>(
                            functions.capitalizeText(widget!.sublabel!),
                            'Anytime between 8am - 10am',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: valueOrDefault<Color>(
                                  widget!.sublabelcolor,
                                  FlutterFlowTheme.of(context).textSecondary,
                                ),
                                fontSize: valueOrDefault<double>(
                                  widget!.subLabelFontSize,
                                  14.0,
                                ),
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
          ],
        ),
      ),
    );
  }
}

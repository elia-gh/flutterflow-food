import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'detox_plan_card_model.dart';
export 'detox_plan_card_model.dart';

class DetoxPlanCardWidget extends StatefulWidget {
  const DetoxPlanCardWidget({
    super.key,
    this.leadingTextIcon,
    this.label,
    this.description,
    Color? labelcolor,
    Color? descriptionColor,
    this.containerbgcolorleft,
    Color? containerbordercolor,
    this.borderRadius,
    bool? hideLabel,
    this.iconContainerSize,
    this.trailingIcon,
    this.onTap,
    this.containerHeight,
    bool? showIcon,
    this.leadingIcon,
    bool? isLeadingIconVisible,
    this.innerPaddingLeadingIcon,
    this.innerPaddingLeadingTextIcon,
    this.containerBgColorRight,
    this.innerPadding,
    bool? showBorder,
  })  : this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.descriptionColor = descriptionColor ?? const Color(0xFF607495),
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.hideLabel = hideLabel ?? true,
        this.showIcon = showIcon ?? false,
        this.isLeadingIconVisible = isLeadingIconVisible ?? true,
        this.showBorder = showBorder ?? false;

  final String? leadingTextIcon;
  final String? label;
  final String? description;
  final Color labelcolor;
  final Color descriptionColor;
  final Color? containerbgcolorleft;
  final Color containerbordercolor;
  final double? borderRadius;
  final bool hideLabel;
  final double? iconContainerSize;
  final Widget? trailingIcon;
  final Future Function()? onTap;
  final double? containerHeight;
  final bool showIcon;
  final Widget? leadingIcon;
  final bool isLeadingIconVisible;
  final double? innerPaddingLeadingIcon;
  final double? innerPaddingLeadingTextIcon;
  final Color? containerBgColorRight;
  final double? innerPadding;
  final bool showBorder;

  @override
  State<DetoxPlanCardWidget> createState() => _DetoxPlanCardWidgetState();
}

class _DetoxPlanCardWidgetState extends State<DetoxPlanCardWidget> {
  late DetoxPlanCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DetoxPlanCardModel());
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
        color: FlutterFlowTheme.of(context).bGCardSubcard1,
        borderRadius: BorderRadius.circular(18.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.showBorder == true
              ? valueOrDefault<double>(
                  widget!.innerPadding,
                  8.0,
                )
              : 0.0,
          0.0,
        )),
        child: InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            await widget.onTap?.call();
          },
          child: Container(
            width: double.infinity,
            height: widget!.containerHeight,
            decoration: BoxDecoration(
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
              gradient: LinearGradient(
                colors: [
                  valueOrDefault<Color>(
                    widget!.containerbgcolorleft,
                    FlutterFlowTheme.of(context).bGCardPrimary1,
                  ),
                  valueOrDefault<Color>(
                    widget!.containerBgColorRight,
                    FlutterFlowTheme.of(context).bGCardPrimary2,
                  )
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(-1.0, 0.0),
                end: AlignmentDirectional(1.0, 0),
              ),
              borderRadius: BorderRadius.circular(valueOrDefault<double>(
                widget!.borderRadius,
                16.0,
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
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Stack(
                              children: [
                                if (valueOrDefault<bool>(
                                  widget!.showIcon,
                                  false,
                                ))
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Container(
                                      width: valueOrDefault<double>(
                                        widget!.iconContainerSize,
                                        28.0,
                                      ),
                                      height: valueOrDefault<double>(
                                        widget!.iconContainerSize,
                                        28.0,
                                      ),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: FlutterFlowTheme.of(context)
                                              .strokeButtonSecondary,
                                          width: 1.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(
                                            valueOrDefault<double>(
                                          widget!.innerPaddingLeadingIcon,
                                          1.0,
                                        )),
                                        child: Container(
                                          width: 24.0,
                                          height: 24.0,
                                          decoration: BoxDecoration(
                                            boxShadow: [
                                              BoxShadow(
                                                blurRadius: 0.0,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .dropShadowXs,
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
                                              begin: AlignmentDirectional(
                                                  0.0, -1.0),
                                              end: AlignmentDirectional(0, 1.0),
                                            ),
                                            shape: BoxShape.circle,
                                          ),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: widget!.leadingIcon!,
                                        ),
                                      ),
                                    ),
                                  ),
                                if (!valueOrDefault<bool>(
                                  widget!.showIcon,
                                  true,
                                ))
                                  Container(
                                    width: valueOrDefault<double>(
                                      widget!.iconContainerSize,
                                      28.0,
                                    ),
                                    height: valueOrDefault<double>(
                                      widget!.iconContainerSize,
                                      28.0,
                                    ),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .strokeButtonSecondary,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding:
                                          EdgeInsets.all(valueOrDefault<double>(
                                        widget!.innerPaddingLeadingTextIcon,
                                        1.0,
                                      )),
                                      child: Container(
                                        width: 24.0,
                                        height: 24.0,
                                        decoration: BoxDecoration(
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 0.0,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .dropShadowXs,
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
                                            begin:
                                                AlignmentDirectional(0.0, -1.0),
                                            end: AlignmentDirectional(0, 1.0),
                                          ),
                                          shape: BoxShape.circle,
                                        ),
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Text(
                                          valueOrDefault<String>(
                                            widget!.leadingTextIcon,
                                            '1',
                                          ),
                                          textAlign: TextAlign.center,
                                          style: FlutterFlowTheme.of(context)
                                              .labelSmall
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                package:
                                                    'whitelableapp_components_library_zjscap',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconPrimary,
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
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
                                        'Day 2',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            color: FlutterFlowTheme.of(context)
                                                .textPrimary,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            lineHeight: 1.5,
                                          ),
                                    ),
                                  Text(
                                    valueOrDefault<String>(
                                      widget!.description,
                                      '5 Recipes',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          letterSpacing: 0.0,
                                        ),
                                  ),
                                ].divide(SizedBox(height: 4.0)),
                              ),
                            ),
                          ].divide(SizedBox(width: 14.0)),
                        ),
                      ),
                      if (valueOrDefault<bool>(
                        widget!.isLeadingIconVisible,
                        true,
                      ))
                        Container(
                          height: 50.0,
                          decoration: BoxDecoration(),
                          child: widget!.trailingIcon!,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

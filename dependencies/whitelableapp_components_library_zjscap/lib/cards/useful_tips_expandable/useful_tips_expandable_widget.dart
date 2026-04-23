import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'useful_tips_expandable_model.dart';
export 'useful_tips_expandable_model.dart';

class UsefulTipsExpandableWidget extends StatefulWidget {
  const UsefulTipsExpandableWidget({
    super.key,
    double? borderRadius,
    this.icon,
    this.title,
    this.description,
    Color? titleColor,
    Color? descriptionColor,
    Color? containerbggradientcolorleft,
    Color? containerbordercolor,
    this.innerBorderRadius,
    bool? hideLabel,
    this.iconContainerSize,
    this.innerCirclePadding,
    this.containerbggradientcolorright,
    this.buttonGradientColorLeft,
    this.buttonGradientColorRight,
    this.innerPaddingContainer,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.titleColor = titleColor ?? const Color(0xFF182248),
        this.descriptionColor = descriptionColor ?? const Color(0xFF607495),
        this.containerbggradientcolorleft =
            containerbggradientcolorleft ?? Colors.white,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.hideLabel = hideLabel ?? true;

  final double borderRadius;
  final Widget? icon;
  final String? title;
  final String? description;
  final Color titleColor;
  final Color descriptionColor;
  final Color containerbggradientcolorleft;
  final Color containerbordercolor;
  final double? innerBorderRadius;
  final bool hideLabel;
  final double? iconContainerSize;
  final double? innerCirclePadding;
  final Color? containerbggradientcolorright;
  final Color? buttonGradientColorLeft;
  final Color? buttonGradientColorRight;
  final double? innerPaddingContainer;

  @override
  State<UsefulTipsExpandableWidget> createState() =>
      _UsefulTipsExpandableWidgetState();
}

class _UsefulTipsExpandableWidgetState
    extends State<UsefulTipsExpandableWidget> {
  late UsefulTipsExpandableModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UsefulTipsExpandableModel());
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
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          16.0,
        )),
        shape: BoxShape.rectangle,
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerbordercolor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.innerPaddingContainer,
          8.0,
        )),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                valueOrDefault<Color>(
                  widget!.containerbggradientcolorleft,
                  FlutterFlowTheme.of(context).bGCardPrimary1,
                ),
                valueOrDefault<Color>(
                  widget!.containerbggradientcolorright,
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
              width: 1.0,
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
                          color: FlutterFlowTheme.of(context)
                              .strokeButtonSecondary,
                          width: 1.0,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(valueOrDefault<double>(
                          widget!.innerCirclePadding,
                          5.0,
                        )),
                        child: Container(
                          width: 24.0,
                          height: 24.0,
                          decoration: BoxDecoration(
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
                              stops: [1.0, 1.0],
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
                                widget!.title,
                                'Useful Tips',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.titleColor,
                                      FlutterFlowTheme.of(context).textPrimary,
                                    ),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          Stack(
                            children: [
                              if (!valueOrDefault<bool>(
                                functions.isTextOverLimit(widget!.description!),
                                true,
                              ))
                                RichText(
                                  textScaler: MediaQuery.of(context).textScaler,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: widget!.description!,
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              letterSpacing: 0.0,
                                            ),
                                      )
                                    ],
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                        ),
                                  ),
                                ),
                              if (valueOrDefault<bool>(
                                functions.isTextOverLimit(widget!.description!),
                                false,
                              ))
                                RichText(
                                  textScaler: MediaQuery.of(context).textScaler,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: functions.truncateText(
                                            widget!.description!,
                                            valueOrDefault<bool>(
                                              _model.isExpanded,
                                              false,
                                            ))!,
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                      TextSpan(
                                        text: _model.isExpanded == true
                                            ? 'Show less'
                                            : 'Show more',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .buttonPrimary1,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                            ),
                                        mouseCursor: SystemMouseCursors.click,
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () async {
                                            _model.isExpanded =
                                                !_model.isExpanded;
                                            safeSetState(() {});
                                          },
                                      )
                                    ],
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                        ),
                                  ),
                                ),
                            ],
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

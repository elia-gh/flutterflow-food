import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'useful_tip_metrics_card_model.dart';
export 'useful_tip_metrics_card_model.dart';

class UsefulTipMetricsCardWidget extends StatefulWidget {
  const UsefulTipMetricsCardWidget({
    super.key,
    double? borderRadius,
    this.icon,
    this.label,
    this.sublabel,
    Color? labelcolor,
    Color? sublabelcolor,
    Color? containerbgcolor,
    this.linkTitle,
    this.linkAction,
    bool? hasLabel,
    this.labelSize,
    this.linkTextSize,
    this.innerBorderColor,
    this.containerbgcolor2,
    bool? hasBorder,
    Color? containerbordercolor,
    double? innerPadding,
    this.leadingButtonSize,
    this.leadingButtonInnerPadding,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.sublabelcolor = sublabelcolor ?? const Color(0xFF607495),
        this.containerbgcolor = containerbgcolor ?? Colors.white,
        this.hasLabel = hasLabel ?? false,
        this.hasBorder = hasBorder ?? false,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.innerPadding = innerPadding ?? 8.0;

  final double borderRadius;
  final Widget? icon;
  final String? label;
  final String? sublabel;
  final Color labelcolor;
  final Color sublabelcolor;
  final Color containerbgcolor;
  final String? linkTitle;
  final Future Function()? linkAction;
  final bool hasLabel;
  final double? labelSize;
  final double? linkTextSize;
  final Color? innerBorderColor;
  final Color? containerbgcolor2;
  final bool hasBorder;
  final Color containerbordercolor;
  final double innerPadding;
  final double? leadingButtonSize;
  final double? leadingButtonInnerPadding;

  @override
  State<UsefulTipMetricsCardWidget> createState() =>
      _UsefulTipMetricsCardWidgetState();
}

class _UsefulTipMetricsCardWidgetState
    extends State<UsefulTipMetricsCardWidget> {
  late UsefulTipMetricsCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UsefulTipMetricsCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget!.hasBorder,
      child: Container(
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).bGSubcardPrimary,
          borderRadius: BorderRadius.circular(18.0),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.containerbordercolor,
              FlutterFlowTheme.of(context).secondary,
            ),
            width: 2.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(valueOrDefault<double>(
            widget!.innerPadding,
            8.0,
          )),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  valueOrDefault<Color>(
                    widget!.containerbgcolor,
                    FlutterFlowTheme.of(context).bGCardPrimary1,
                  ),
                  valueOrDefault<Color>(
                    widget!.containerbgcolor2,
                    FlutterFlowTheme.of(context).bGCardPrimary2,
                  )
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(-1.0, 0.0),
                end: AlignmentDirectional(1.0, 0),
              ),
              borderRadius: BorderRadius.circular(valueOrDefault<double>(
                widget!.borderRadius,
                12.0,
              )),
              border: Border.all(
                color: valueOrDefault<Color>(
                  widget!.innerBorderColor,
                  FlutterFlowTheme.of(context).strokePrimary,
                ),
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
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Container(
                          width: valueOrDefault<double>(
                            widget!.leadingButtonSize,
                            48.0,
                          ),
                          height: valueOrDefault<double>(
                            widget!.leadingButtonSize,
                            48.0,
                          ),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color:
                                  FlutterFlowTheme.of(context).strokeTertiary,
                              width: 1.0,
                            ),
                          ),
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Padding(
                              padding: EdgeInsets.all(valueOrDefault<double>(
                                widget!.leadingButtonInnerPadding,
                                5.0,
                              )),
                              child: Container(
                                width: double.infinity,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4.0,
                                      color: FlutterFlowTheme.of(context)
                                          .dropShadowXs,
                                      offset: Offset(
                                        2.0,
                                        2.0,
                                      ),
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
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (widget!.hasLabel)
                              Text(
                                valueOrDefault<String>(
                                  widget!.label,
                                  'Label',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: valueOrDefault<Color>(
                                        widget!.labelcolor,
                                        FlutterFlowTheme.of(context)
                                            .textPrimary,
                                      ),
                                      fontSize: valueOrDefault<double>(
                                        widget!.labelSize,
                                        16.0,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            Text(
                              valueOrDefault<String>(
                                widget!.sublabel,
                                '--',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.sublabelcolor,
                                      FlutterFlowTheme.of(context)
                                          .secondaryText,
                                    ),
                                    fontSize: 14.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 10.0, 0.0, 0.0),
                              child: wrapWithModel(
                                model: _model.primaryLinkButtonDynamicModel,
                                updateCallback: () => safeSetState(() {}),
                                child: PrimaryLinkButtonDynamicWidget(
                                  buttonName: widget!.linkTitle,
                                  isDisabled: false,
                                  buttonIcon: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .buttonPrimary1,
                                    size: 16.0,
                                  ),
                                  isDisabledIcon: false,
                                  textSize: valueOrDefault<double>(
                                    widget!.linkTextSize,
                                    14.0,
                                  ),
                                  onTap: () async {
                                    await widget.linkAction?.call();
                                  },
                                ),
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
      ),
    );
  }
}

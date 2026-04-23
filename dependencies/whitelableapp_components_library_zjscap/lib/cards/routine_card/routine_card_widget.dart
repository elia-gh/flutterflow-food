import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'routine_card_model.dart';
export 'routine_card_model.dart';

class RoutineCardWidget extends StatefulWidget {
  const RoutineCardWidget({
    super.key,
    double? borderRadius,
    this.icon,
    this.label,
    this.sublabel,
    Color? labelcolor,
    Color? sublabelcolor,
    Color? containerbgcolor,
    Color? containerbordercolor,
    double? borderthickness,
    double? innderpadding,
    this.iconYAxisAlignment,
    Color? mainCointainerBgColor,
    this.rightIcon,
    bool? isFloating,
    this.containerHeight,
    this.containerWidth,
    bool? showBorder,
    bool? useIconButtonComponent,
    this.onTap,
    this.sublabelSize,
    this.containerbgcolor2,
    bool? isImageIcon,
    this.imageIcon,
    this.contentPadding,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.sublabelcolor = sublabelcolor ?? const Color(0xFF607495),
        this.containerbgcolor = containerbgcolor ?? Colors.white,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.borderthickness = borderthickness ?? 2.0,
        this.innderpadding = innderpadding ?? 8.0,
        this.mainCointainerBgColor =
            mainCointainerBgColor ?? const Color(0x33FFFFFF),
        this.isFloating = isFloating ?? true,
        this.showBorder = showBorder ?? true,
        this.useIconButtonComponent = useIconButtonComponent ?? false,
        this.isImageIcon = isImageIcon ?? false;

  final double borderRadius;
  final Widget? icon;
  final String? label;
  final String? sublabel;
  final Color labelcolor;
  final Color sublabelcolor;
  final Color containerbgcolor;
  final Color containerbordercolor;
  final double borderthickness;
  final double innderpadding;
  final double? iconYAxisAlignment;
  final Color mainCointainerBgColor;
  final Widget? rightIcon;
  final bool isFloating;
  final double? containerHeight;
  final double? containerWidth;
  final bool showBorder;
  final bool useIconButtonComponent;
  final Future Function()? onTap;
  final double? sublabelSize;
  final Color? containerbgcolor2;
  final bool isImageIcon;
  final String? imageIcon;
  final double? contentPadding;

  @override
  State<RoutineCardWidget> createState() => _RoutineCardWidgetState();
}

class _RoutineCardWidgetState extends State<RoutineCardWidget> {
  late RoutineCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RoutineCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onTap?.call();
      },
      child: Container(
        width: valueOrDefault<double>(
          widget!.containerWidth,
          343.0,
        ),
        height: widget!.containerHeight,
        decoration: BoxDecoration(
          color: valueOrDefault<Color>(
            widget!.mainCointainerBgColor,
            FlutterFlowTheme.of(context).bGSubcardPrimary,
          ),
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color:
                  widget!.isFloating ? Color(0xB2DAE5ED) : Colors.transparent,
              offset: Offset(
                2.0,
                2.0,
              ),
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
            width: valueOrDefault<double>(
              widget!.borderthickness,
              2.0,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(valueOrDefault<double>(
            widget!.showBorder == true
                ? valueOrDefault<double>(
                    widget!.innderpadding,
                    8.0,
                  )
                : 0.0,
            8.0,
          )),
          child: Container(
            width: 100.0,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 2.0,
                  color: widget!.isFloating
                      ? Color(0x4DFFFFFF)
                      : Colors.transparent,
                  offset: Offset(1.0, 0.0),
                )
              ],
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
                stops: [0.0, 0.6],
                begin: AlignmentDirectional(-1.0, 0.87),
                end: AlignmentDirectional(1.0, -0.87),
              ),
              borderRadius: BorderRadius.circular(valueOrDefault<double>(
                widget!.borderRadius,
                12.0,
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
              padding: EdgeInsets.all(valueOrDefault<double>(
                widget!.contentPadding,
                12.0,
              )),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      if (widget!.useIconButtonComponent)
                        wrapWithModel(
                          model: _model.iconButtonModel1,
                          updateCallback: () => safeSetState(() {}),
                          child: IconButtonWidget(
                            buttonDiameter: 44.0,
                            borderColor: FlutterFlowTheme.of(context)
                                .strokeButtonSecondary,
                            innerPadding: 5.0,
                            buttonColor:
                                FlutterFlowTheme.of(context).bGPopupGradientTop,
                            isGradient: true,
                            buttonIcon: widget!.icon,
                            gradientColor1:
                                FlutterFlowTheme.of(context).bGPopupGradientTop,
                            gradientColor2: FlutterFlowTheme.of(context)
                                .bGPopupGradientBottom,
                            isDisabled: false,
                            onTapAction: () async {},
                          ),
                        ),
                      if (widget!.isImageIcon)
                        Align(
                          alignment: AlignmentDirectional(
                              0.0,
                              valueOrDefault<double>(
                                widget!.iconYAxisAlignment,
                                0.0,
                              )),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).strokeWhite,
                                width: 1.0,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4.0),
                              child: Image.network(
                                widget!.imageIcon!,
                                width: 44.0,
                                height: 44.0,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget!.label,
                            '--',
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
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                        if (widget!.sublabel != null && widget!.sublabel != '')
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
                                    FlutterFlowTheme.of(context).secondaryText,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.sublabelSize,
                                    14.0,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                      ].divide(SizedBox(height: 4.0)),
                    ),
                  ),
                  if (widget!.rightIcon != null)
                    Align(
                      alignment: AlignmentDirectional(
                          0.0,
                          valueOrDefault<double>(
                            widget!.iconYAxisAlignment,
                            0.0,
                          )),
                      child: Container(
                        width: 44.0,
                        height: 44.0,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.transparent,
                            width: 1.0,
                          ),
                        ),
                        child: wrapWithModel(
                          model: _model.iconButtonModel2,
                          updateCallback: () => safeSetState(() {}),
                          child: IconButtonWidget(
                            buttonDiameter: 44.0,
                            borderColor: FlutterFlowTheme.of(context)
                                .strokeButtonSecondary,
                            innerPadding: 5.0,
                            buttonColor: FlutterFlowTheme.of(context)
                                .buttonSecondaryDefault,
                            isGradient: true,
                            buttonIcon: widget!.rightIcon,
                            gradientColor1: FlutterFlowTheme.of(context)
                                .buttonSecondaryDefault,
                            gradientColor2: FlutterFlowTheme.of(context)
                                .buttonSecondaryDefault,
                            isDisabled: false,
                            onTapAction: () async {},
                          ),
                        ),
                      ),
                    ),
                ].divide(SizedBox(width: 10.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

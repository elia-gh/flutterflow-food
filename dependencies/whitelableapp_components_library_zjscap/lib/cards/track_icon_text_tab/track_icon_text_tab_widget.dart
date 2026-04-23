import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'track_icon_text_tab_model.dart';
export 'track_icon_text_tab_model.dart';

class TrackIconTextTabWidget extends StatefulWidget {
  const TrackIconTextTabWidget({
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
    this.category,
    this.sublabel,
    this.sublabelSize,
    this.sublabelColor,
    this.isDegreeVisible,
    this.labelHours,
    this.labelMinutes,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.containerbgcolor = containerbgcolor ?? Colors.white,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.innerPadding = innerPadding ?? 8.0;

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
  final String? category;
  final String? sublabel;
  final double? sublabelSize;
  final Color? sublabelColor;
  final bool? isDegreeVisible;
  final int? labelHours;
  final int? labelMinutes;

  @override
  State<TrackIconTextTabWidget> createState() => _TrackIconTextTabWidgetState();
}

class _TrackIconTextTabWidgetState extends State<TrackIconTextTabWidget> {
  late TrackIconTextTabModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TrackIconTextTabModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      elevation: 0.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.innerBorderRadius,
          16.0,
        )),
      ),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 2.0,
              color: FlutterFlowTheme.of(context).dropShadowM,
              offset: Offset(1.0, 0.0),
            )
          ],
          gradient: LinearGradient(
            colors: [
              FlutterFlowTheme.of(context).cardGradient1,
              FlutterFlowTheme.of(context).cardGradient2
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
                child: Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: BoxDecoration(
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
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                if (widget!.label != null &&
                                    widget!.label != '')
                                  Text(
                                    valueOrDefault<String>(
                                      widget!.label,
                                      '2,402',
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
                                          fontSize: widget!.labelSize,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                        ),
                                  ),
                                if ((widget!.labelHours != null) ||
                                    (widget!.labelMinutes != null))
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      if (widget!.labelHours != null)
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              valueOrDefault<String>(
                                                widget!.labelHours?.toString(),
                                                '7',
                                              ),
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .bodyMedium
                                                  .override(
                                                    fontFamily:
                                                        'SF Pro Display',
                                                    package:
                                                        'whitelableapp_components_library_zjscap',
                                                    color:
                                                        valueOrDefault<Color>(
                                                      widget!.labelcolor,
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .textPrimary,
                                                    ),
                                                    fontSize: widget!.labelSize,
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                            ),
                                            Text(
                                              'H',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                          ],
                                        ),
                                      if (widget!.labelMinutes != null)
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 1.0),
                                              child: Text(
                                                valueOrDefault<String>(
                                                  widget!.labelMinutes
                                                      ?.toString(),
                                                  '45',
                                                ),
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      fontFamily:
                                                          'SF Pro Display',
                                                      package:
                                                          'whitelableapp_components_library_zjscap',
                                                      color:
                                                          valueOrDefault<Color>(
                                                        widget!.labelcolor,
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .textPrimary,
                                                      ),
                                                      fontSize:
                                                          widget!.labelSize,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              'M',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                          ],
                                        ),
                                    ].divide(SizedBox(
                                        width: (widget!.labelHours != null) &&
                                                (widget!.labelMinutes != null)
                                            ? 4.0
                                            : 0.0)),
                                  ),
                                if (widget!.isDegreeVisible ?? true)
                                  Text(
                                    '°',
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
                                          fontSize: widget!.labelSize,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                        ),
                                  ),
                              ],
                            ),
                            if (widget!.sublabel != null &&
                                widget!.sublabel != '')
                              Text(
                                valueOrDefault<String>(
                                  widget!.sublabel,
                                  'Today at 12:50 PM',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: widget!.sublabelColor,
                                      fontSize: widget!.sublabelSize,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                          ].divide(SizedBox(width: 4.0)),
                        ),
                        Text(
                          valueOrDefault<String>(
                            widget!.category,
                            'STEPS',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ],
                    ),
                    widget!.rightIcon!,
                  ],
                ),
              ),
            ].divide(SizedBox(width: 8.0)),
          ),
        ),
      ),
    );
  }
}

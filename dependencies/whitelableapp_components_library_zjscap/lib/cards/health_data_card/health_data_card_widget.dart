import '/badges/dynamic_badge/dynamic_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'health_data_card_model.dart';
export 'health_data_card_model.dart';

class HealthDataCardWidget extends StatefulWidget {
  const HealthDataCardWidget({
    super.key,
    required this.borderRadius,
    required this.icon,
    required this.label,
    required this.sublabel,
    required this.labelcolor,
    required this.sublabelcolor,
    required this.containerbgcolor,
    required this.containerbordercolor,
    required this.bggradient1,
    required this.bggradient2,
    required this.borderthickness,
    this.contentPadding,
    bool? showIcon,
    this.badgeLabel,
    this.badgeFontColor,
    this.badgeBorderRadius,
    this.badgeXPadding,
    this.badgeYPadding,
    this.badgeBgColor1,
    this.badgeBgColor2,
    this.badgeBorderColor,
    this.badgeDropShadowColor,
    bool? isImage,
    bool? isPdf,
    this.fileUrl,
  })  : this.showIcon = showIcon ?? false,
        this.isImage = isImage ?? false,
        this.isPdf = isPdf ?? false;

  final double? borderRadius;
  final Widget? icon;
  final String? label;
  final String? sublabel;
  final Color? labelcolor;
  final Color? sublabelcolor;
  final Color? containerbgcolor;
  final Color? containerbordercolor;
  final Color? bggradient1;
  final Color? bggradient2;
  final double? borderthickness;
  final double? contentPadding;
  final bool showIcon;
  final String? badgeLabel;
  final Color? badgeFontColor;
  final double? badgeBorderRadius;
  final double? badgeXPadding;
  final double? badgeYPadding;
  final Color? badgeBgColor1;
  final Color? badgeBgColor2;
  final Color? badgeBorderColor;
  final Color? badgeDropShadowColor;
  final bool isImage;
  final bool isPdf;
  final dynamic fileUrl;

  @override
  State<HealthDataCardWidget> createState() => _HealthDataCardWidgetState();
}

class _HealthDataCardWidgetState extends State<HealthDataCardWidget> {
  late HealthDataCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HealthDataCardModel());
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
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: FlutterFlowTheme.of(context).dropShadowM,
            offset: Offset(
              0.0,
              2.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bggradient1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bggradient2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          0.0,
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
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.contentPadding,
          0.0,
        )),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if ((widget!.isImage == true) || (widget!.isPdf == true))
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Container(
                    width: 84.0,
                    height: 84.0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).strokeWhite,
                        width: 1.0,
                      ),
                    ),
                    child: Builder(
                      builder: (context) {
                        if (widget!.isPdf) {
                          return Container(
                            width: 85.0,
                            height: 85.0,
                            child: custom_widgets.PdfThumbnailFromUrl(
                              width: 85.0,
                              height: 85.0,
                              url: widget!.fileUrl!.toString(),
                              dpi: 144.0,
                            ),
                          );
                        } else {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(0.0),
                            child: Image.network(
                              widget!.fileUrl!.toString(),
                              fit: BoxFit.cover,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ),
              ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                    child: wrapWithModel(
                      model: _model.dynamicBadgeModel,
                      updateCallback: () => safeSetState(() {}),
                      child: DynamicBadgeWidget(
                        fontcolor: widget!.badgeFontColor,
                        fontsize: 12.0,
                        label: widget!.badgeLabel,
                        bgColor1: widget!.badgeBgColor1,
                        bgColor2: widget!.badgeBgColor2,
                        dropShadowColor: widget!.badgeDropShadowColor,
                        borderColor: widget!.badgeBorderColor,
                        borderRadius: valueOrDefault<double>(
                          widget!.badgeBorderRadius,
                          500.0,
                        ),
                        gradientAngleDegrees: 270.0,
                        xPadding: widget!.badgeXPadding,
                        yPadding: widget!.badgeYPadding,
                      ),
                    ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.label,
                      '--',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: valueOrDefault<Color>(
                            widget!.labelcolor,
                            FlutterFlowTheme.of(context).textPrimary,
                          ),
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                    child: Text(
                      valueOrDefault<String>(
                        widget!.sublabel,
                        '--',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.sublabelcolor,
                              FlutterFlowTheme.of(context).secondaryText,
                            ),
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            if (widget!.showIcon)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                child: Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                  ),
                  child: widget!.icon!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

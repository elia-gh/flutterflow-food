import '/badges/dot_badge_dynamic_color/dot_badge_dynamic_color_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'card_with_badge_model.dart';
export 'card_with_badge_model.dart';

class CardWithBadgeWidget extends StatefulWidget {
  const CardWithBadgeWidget({
    super.key,
    required this.title,
    this.description,
    this.onCardTapAction,
    this.imageBase64,
    this.titleFontSizeIfList,
    this.titleFontSize,
    this.descriptionFontSize,
    this.dateFontSize,
    this.titleFontColor,
    this.descriptionFontColor,
    this.dateColor,
    this.dateIcon,
    this.date,
    this.badgeText,
    this.badgeTextColor,
    bool? isListview,
    bool? isDescriptionHTMLViewer,
    this.cardHeight,
    this.titleMaxChar,
  })  : this.isListview = isListview ?? false,
        this.isDescriptionHTMLViewer = isDescriptionHTMLViewer ?? false;

  final String? title;
  final String? description;
  final Future Function()? onCardTapAction;
  final String? imageBase64;
  final double? titleFontSizeIfList;
  final double? titleFontSize;
  final double? descriptionFontSize;
  final double? dateFontSize;
  final Color? titleFontColor;
  final Color? descriptionFontColor;
  final Color? dateColor;
  final Widget? dateIcon;
  final DateTime? date;
  final String? badgeText;
  final Color? badgeTextColor;
  final bool isListview;
  final bool isDescriptionHTMLViewer;
  final double? cardHeight;
  final int? titleMaxChar;

  @override
  State<CardWithBadgeWidget> createState() => _CardWithBadgeWidgetState();
}

class _CardWithBadgeWidgetState extends State<CardWithBadgeWidget> {
  late CardWithBadgeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CardWithBadgeModel());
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
        await widget.onCardTapAction?.call();
      },
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: FlutterFlowTheme.of(context).dropShadowS2,
              offset: Offset(
                2.0,
                2.0,
              ),
            )
          ],
          gradient: LinearGradient(
            colors: [
              FlutterFlowTheme.of(context).bGCardPrimary1,
              FlutterFlowTheme.of(context).bGCardPrimary2
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(-1.0, 0.0),
            end: AlignmentDirectional(1.0, 0),
          ),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).strokePrimary,
            width: 2.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if ((widget!.imageBase64 != '') && (widget!.isListview == false))
                Container(
                  width: double.infinity,
                  constraints: BoxConstraints(
                    maxHeight: 169.0,
                  ),
                  decoration: BoxDecoration(),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0x80D2B5BF), Color(0x00FFFFFF)],
                        stops: [0.0, 1.0],
                        begin: AlignmentDirectional(0.0, -1.0),
                        end: AlignmentDirectional(0, 1.0),
                      ),
                      borderRadius: BorderRadius.circular(4.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).strokePrimary,
                        width: 2.0,
                      ),
                    ),
                    child: Builder(
                      builder: (context) {
                        if (widget!.imageBase64 != null &&
                            widget!.imageBase64 != '') {
                          return Padding(
                            padding: EdgeInsets.all(1.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4.0),
                              child: Image.memory(
                                functions
                                        .base64ToFFUploadFile(
                                            widget!.imageBase64!,
                                            'image',
                                            'img')
                                        .bytes ??
                                    Uint8List.fromList([]),
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        } else {
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ),
              Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if ((widget!.imageBase64 != '') &&
                      (widget!.isListview == true))
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 6.0, 0.0),
                      child: Container(
                        width: 64.0,
                        height: 64.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(6.0),
                          border: Border.all(
                            color: FlutterFlowTheme.of(context).strokeWhite,
                            width: 1.31,
                          ),
                        ),
                        child: Builder(
                          builder: (context) {
                            if (widget!.imageBase64 != null &&
                                widget!.imageBase64 != '') {
                              return Padding(
                                padding: EdgeInsets.all(1.0),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(4.0),
                                  child: Image.memory(
                                    functions
                                            .base64ToFFUploadFile(
                                                widget!.imageBase64!,
                                                'image',
                                                'img')
                                            .bytes ??
                                        Uint8List.fromList([]),
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            } else {
                              return Container(
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              6.0, 0.0, 0.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Align(
                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                  child: Text(
                                    valueOrDefault<String>(
                                      widget!.title,
                                      '--',
                                    ).maybeHandleOverflow(
                                      maxChars: widget!.titleMaxChar,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          color: widget!.titleFontColor,
                                          fontSize: widget!.titleFontSize,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 0.0, 0.0, 0.0),
                                child: wrapWithModel(
                                  model: _model.dotBadgeDynamicColorModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: DotBadgeDynamicColorWidget(
                                    text: widget!.badgeText,
                                    buttonColor: Colors.transparent,
                                    textColor: widget!.badgeTextColor,
                                    isGradient: true,
                                    bgGradient1: FlutterFlowTheme.of(context)
                                        .bGCardPrimary1,
                                    bgGradient2: FlutterFlowTheme.of(context)
                                        .bGCardPrimary2,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .strokePrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(-1.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 4.0, 0.0, 0.0),
                            child: Builder(
                              builder: (context) {
                                if (widget!.isDescriptionHTMLViewer == true) {
                                  return Html(
                                    data: widget!.description!,
                                    onLinkTap: (url, _, __) => launchURL(url!),
                                  );
                                } else {
                                  return Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        6.0, 0.0, 0.0, 0.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        widget!.description,
                                        '--',
                                      ).maybeHandleOverflow(
                                        maxChars: 220,
                                        replacement: '…',
                                      ),
                                      textAlign: TextAlign.start,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            color: widget!.descriptionFontColor,
                                            fontSize:
                                                widget!.descriptionFontSize,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              6.0, 6.0, 0.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 4.0, 0.0),
                                child: Icon(
                                  FFIcons.kcalendarBlank,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 14.0,
                                ),
                              ),
                              Text(
                                valueOrDefault<String>(
                                  dateTimeFormat("MMMMEEEEd", widget!.date),
                                  '--',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: widget!.dateColor,
                                      fontSize: widget!.dateFontSize,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ].divide(SizedBox(height: 12.0)),
          ),
        ),
      ),
    );
  }
}

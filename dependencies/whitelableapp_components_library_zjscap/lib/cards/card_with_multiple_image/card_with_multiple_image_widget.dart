import '/badges/dot_badge_dynamic_color/dot_badge_dynamic_color_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'card_with_multiple_image_model.dart';
export 'card_with_multiple_image_model.dart';

class CardWithMultipleImageWidget extends StatefulWidget {
  const CardWithMultipleImageWidget({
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
    bool? showFiles,
    this.fileName,
    this.fileBlob,
  })  : this.isListview = isListview ?? false,
        this.isDescriptionHTMLViewer = isDescriptionHTMLViewer ?? false,
        this.showFiles = showFiles ?? false;

  final String? title;
  final String? description;
  final Future Function()? onCardTapAction;
  final List<String>? imageBase64;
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
  final bool showFiles;
  final List<String>? fileName;
  final List<String>? fileBlob;

  @override
  State<CardWithMultipleImageWidget> createState() =>
      _CardWithMultipleImageWidgetState();
}

class _CardWithMultipleImageWidgetState
    extends State<CardWithMultipleImageWidget> {
  late CardWithMultipleImageModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CardWithMultipleImageModel());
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
              if ((widget!.imageBase64!.length >= 1) &&
                  (widget!.isListview == false))
                Container(
                  width: double.infinity,
                  constraints: BoxConstraints(
                    maxHeight: 169.0,
                  ),
                  decoration: BoxDecoration(),
                  child: Builder(
                    builder: (context) {
                      if (widget!.imageBase64?.length == 1) {
                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0x80D2B5BF),
                                FlutterFlowTheme.of(context)
                                    .bGFrameGradientBottom
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            borderRadius: BorderRadius.circular(4.0),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).strokePrimary,
                              width: 0.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(1.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4.0),
                              child: Image.memory(
                                functions
                                        .base64ToFFUploadFile(
                                            widget!.imageBase64!.firstOrNull!,
                                            'image1',
                                            '.img')
                                        .bytes ??
                                    Uint8List.fromList([]),
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      } else if (widget!.imageBase64?.length == 2) {
                        return Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0x80D2B5BF),
                                      FlutterFlowTheme.of(context)
                                          .bGFrameGradientBottom
                                    ],
                                    stops: [0.0, 1.0],
                                    begin: AlignmentDirectional(0.0, -1.0),
                                    end: AlignmentDirectional(0, 1.0),
                                  ),
                                  borderRadius: BorderRadius.circular(4.0),
                                  border: Border.all(
                                    color: FlutterFlowTheme.of(context)
                                        .strokePrimary,
                                    width: 0.0,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(1.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4.0),
                                    child: Image.memory(
                                      functions
                                              .base64ToFFUploadFile(
                                                  (widget!.imageBase64!
                                                      .elementAtOrNull(0))!,
                                                  'image1',
                                                  '.img')
                                              .bytes ??
                                          Uint8List.fromList([]),
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0x80D2B5BF),
                                      FlutterFlowTheme.of(context)
                                          .bGFrameGradientBottom
                                    ],
                                    stops: [0.0, 1.0],
                                    begin: AlignmentDirectional(0.0, -1.0),
                                    end: AlignmentDirectional(0, 1.0),
                                  ),
                                  borderRadius: BorderRadius.circular(4.0),
                                  border: Border.all(
                                    color: FlutterFlowTheme.of(context)
                                        .strokePrimary,
                                    width: 0.0,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(1.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4.0),
                                    child: Image.memory(
                                      functions
                                              .base64ToFFUploadFile(
                                                  (widget!.imageBase64!
                                                      .elementAtOrNull(1))!,
                                                  'image2',
                                                  '.img')
                                              .bytes ??
                                          Uint8List.fromList([]),
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        );
                      } else if (widget!.imageBase64!.length >= 3) {
                        return Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0x80D2B5BF),
                                      FlutterFlowTheme.of(context)
                                          .bGFrameGradientBottom
                                    ],
                                    stops: [0.0, 1.0],
                                    begin: AlignmentDirectional(0.0, -1.0),
                                    end: AlignmentDirectional(0, 1.0),
                                  ),
                                  borderRadius: BorderRadius.circular(4.0),
                                  border: Border.all(
                                    color: FlutterFlowTheme.of(context)
                                        .strokePrimary,
                                    width: 0.0,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(1.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4.0),
                                    child: Image.memory(
                                      functions
                                              .base64ToFFUploadFile(
                                                  (widget!.imageBase64!
                                                      .elementAtOrNull(0))!,
                                                  'image1',
                                                  '.img')
                                              .bytes ??
                                          Uint8List.fromList([]),
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Expanded(
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0x80D2B5BF),
                                            FlutterFlowTheme.of(context)
                                                .bGFrameGradientBottom
                                          ],
                                          stops: [0.0, 1.0],
                                          begin:
                                              AlignmentDirectional(0.0, -1.0),
                                          end: AlignmentDirectional(0, 1.0),
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                        border: Border.all(
                                          color: FlutterFlowTheme.of(context)
                                              .strokePrimary,
                                          width: 0.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(1.0),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(4.0),
                                          child: Image.memory(
                                            functions
                                                    .base64ToFFUploadFile(
                                                        (widget!.imageBase64!
                                                            .elementAtOrNull(
                                                                1))!,
                                                        'image2',
                                                        '.img')
                                                    .bytes ??
                                                Uint8List.fromList([]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0x80D2B5BF),
                                            FlutterFlowTheme.of(context)
                                                .bGFrameGradientBottom
                                          ],
                                          stops: [0.0, 1.0],
                                          begin:
                                              AlignmentDirectional(0.0, -1.0),
                                          end: AlignmentDirectional(0, 1.0),
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                        border: Border.all(
                                          color: FlutterFlowTheme.of(context)
                                              .strokePrimary,
                                          width: 0.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(1.0),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(4.0),
                                          child: Image.memory(
                                            functions
                                                    .base64ToFFUploadFile(
                                                        (widget!.imageBase64!
                                                            .elementAtOrNull(
                                                                2))!,
                                                        'image3',
                                                        '.img')
                                                    .bytes ??
                                                Uint8List.fromList([]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 8.0)),
                              ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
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
              Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (((widget!.imageBase64?.firstOrNull != null &&
                              widget!.imageBase64?.firstOrNull != '') !=
                          null) &&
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
                            if (widget!.imageBase64?.firstOrNull != null &&
                                widget!.imageBase64?.firstOrNull != '') {
                              return Padding(
                                padding: EdgeInsets.all(1.0),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(4.0),
                                  child: Image.memory(
                                    functions
                                            .base64ToFFUploadFile(
                                                widget!
                                                    .imageBase64!.firstOrNull!,
                                                'image1',
                                                '.img')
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
                                    buttonColor: Color(0x00000000),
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
                        if (widget!.showFiles)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                6.0, 8.0, 0.0, 0.0),
                            child: Builder(
                              builder: (context) {
                                final files = widget!.fileName?.toList() ?? [];

                                return Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children:
                                      List.generate(files.length, (filesIndex) {
                                    final filesItem = files[filesIndex];
                                    return Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        IconButtonWidget(
                                          key: Key(
                                              'Key203_${filesIndex}_of_${files.length}'),
                                          buttonDiameter: 44.0,
                                          borderColor:
                                              FlutterFlowTheme.of(context)
                                                  .strokeButtonSecondary,
                                          innerPadding: 4.0,
                                          buttonColor:
                                              FlutterFlowTheme.of(context)
                                                  .buttonSecondary,
                                          isGradient: false,
                                          buttonIcon: Icon(
                                            FFIcons.kfileArrowDown1,
                                            color: FlutterFlowTheme.of(context)
                                                .iconPrimary,
                                            size: 16.0,
                                          ),
                                          isDisabled: false,
                                          onTapAction: () async {
                                            await downloadFile(
                                              filename: filesItem,
                                              uploadedFile: functions
                                                  .base64ToFFUploadFile(
                                                      (widget!.fileBlob!
                                                          .elementAtOrNull(
                                                              filesIndex))!,
                                                      filesItem,
                                                      ''),
                                            );
                                          },
                                        ),
                                        Text(
                                          filesItem,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                package:
                                                    'whitelableapp_components_library_zjscap',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .textTertiary,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 8.0)),
                                    );
                                  }).divide(SizedBox(height: 2.0)),
                                );
                              },
                            ),
                          ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              6.0, 8.0, 0.0, 0.0),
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
                                  size: 16.0,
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

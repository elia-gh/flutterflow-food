import '/buttons/icon_button/icon_button_widget.dart';
import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'media_card_model.dart';
export 'media_card_model.dart';

class MediaCardWidget extends StatefulWidget {
  const MediaCardWidget({
    super.key,
    required this.itemName,
    this.description,
    this.onCardTapAction,
    this.onLinkButtonTapAction,
    this.urlPath,
    this.attachmentType,
    this.itemNameFontSize,
    this.descriptionFontSize,
    this.timeFontSize,
    this.linkButtonFontSize,
    this.itemNameFontColor,
    this.descriptionFontColor,
    this.timeColor,
    this.timeIcon,
    this.timeText,
    this.linkButtonName,
    bool? showLinkButton,
    bool? isContentRightSideIconCustomized,
    this.contentRightSideIcon,
    this.contentRightSideIconAction,
    this.pdfOnTap,
  })  : this.showLinkButton = showLinkButton ?? false,
        this.isContentRightSideIconCustomized =
            isContentRightSideIconCustomized ?? false;

  final String? itemName;
  final String? description;
  final Future Function()? onCardTapAction;
  final Future Function()? onLinkButtonTapAction;
  final dynamic urlPath;
  final String? attachmentType;
  final double? itemNameFontSize;
  final double? descriptionFontSize;
  final double? timeFontSize;
  final int? linkButtonFontSize;
  final Color? itemNameFontColor;
  final Color? descriptionFontColor;
  final Color? timeColor;
  final Widget? timeIcon;
  final String? timeText;
  final String? linkButtonName;
  final bool showLinkButton;
  final bool isContentRightSideIconCustomized;
  final Widget? contentRightSideIcon;
  final Future Function()? contentRightSideIconAction;
  final Future Function()? pdfOnTap;

  @override
  State<MediaCardWidget> createState() => _MediaCardWidgetState();
}

class _MediaCardWidgetState extends State<MediaCardWidget> {
  late MediaCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MediaCardModel());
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
              blurRadius: 16.0,
              color: FlutterFlowTheme.of(context).dropShadowM,
              offset: Offset(
                4.0,
                4.0,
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
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Padding(
          padding: EdgeInsets.all(12.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if ((widget!.urlPath != null) &&
                  (widget!.attachmentType != null &&
                      widget!.attachmentType != ''))
                Container(
                  decoration: BoxDecoration(),
                  child: Builder(
                    builder: (context) {
                      if ((widget!.attachmentType == 'image') &&
                          (widget!.urlPath != null)) {
                        return Container(
                          constraints: BoxConstraints(
                            maxHeight: 169.0,
                          ),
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
                          child: Padding(
                            padding: EdgeInsets.all(1.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4.0),
                              child: Image.network(
                                widget!.urlPath!.toString(),
                                width: double.infinity,
                                height: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      } else if ((widget!.attachmentType == 'file') &&
                          (widget!.urlPath != null)) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: Container(
                            constraints: BoxConstraints(
                              maxHeight: 169.0,
                            ),
                            decoration: BoxDecoration(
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
                                color: FlutterFlowTheme.of(context)
                                    .strokeSecondary,
                                width: 2.0,
                              ),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0x80D2B5BF),
                                    Color(0x00FFFFFF)
                                  ],
                                  stops: [0.0, 1.0],
                                  begin: AlignmentDirectional(0.0, -1.0),
                                  end: AlignmentDirectional(0, 1.0),
                                ),
                                borderRadius: BorderRadius.circular(0.0),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(8.0),
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    await widget.pdfOnTap?.call();
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      wrapWithModel(
                                        model: _model.iconButtonModel,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: IconButtonWidget(
                                          buttonDiameter: 44.0,
                                          borderColor:
                                              FlutterFlowTheme.of(context)
                                                  .strokeButtonSecondary,
                                          innerPadding: 4.0,
                                          buttonColor:
                                              FlutterFlowTheme.of(context)
                                                  .buttonSecondaryDefault,
                                          isGradient: false,
                                          buttonIcon: Icon(
                                            FFIcons.kfileArrowDown,
                                            color: FlutterFlowTheme.of(context)
                                                .iconPrimary,
                                            size: 16.0,
                                          ),
                                          isDisabled: false,
                                          onTapAction: () async {},
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          valueOrDefault<String>(
                                            widget!.urlPath?.toString(),
                                            '--',
                                          ).maybeHandleOverflow(
                                            maxChars: 20,
                                          ),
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
                                    ].divide(SizedBox(width: 9.0)),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      } else if (widget!.attachmentType == 'video') {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(4.0),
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
                                color:
                                    FlutterFlowTheme.of(context).strokePrimary,
                                width: 2.0,
                              ),
                            ),
                            child: FlutterFlowVideoPlayer(
                              path: widget!.urlPath!.toString(),
                              videoType: VideoType.network,
                              width: double.infinity,
                              autoPlay: false,
                              looping: false,
                              showControls: true,
                              allowFullScreen: true,
                              allowPlaybackSpeedMenu: true,
                            ),
                          ),
                        );
                      } else if (widget!.attachmentType == 'audio') {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: Container(
                            constraints: BoxConstraints(
                              maxHeight: 169.0,
                            ),
                            decoration: BoxDecoration(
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
                                color: FlutterFlowTheme.of(context)
                                    .strokeSecondary,
                                width: 2.0,
                              ),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0x80D2B5BF),
                                    Color(0x00FFFFFF)
                                  ],
                                  stops: [0.0, 1.0],
                                  begin: AlignmentDirectional(0.0, -1.0),
                                  end: AlignmentDirectional(0, 1.0),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    8.0, 8.0, 11.0, 8.0),
                                child: Container(
                                  width: double.infinity,
                                  height: 45.0,
                                  child: custom_widgets.CustomAudioPlayerV2(
                                    width: double.infinity,
                                    height: 45.0,
                                    audioUrl:
                                        'https://filesamples.com/samples/audio/mp3/sample3.mp3',
                                    durationFontColor:
                                        FlutterFlowTheme.of(context)
                                            .textPrimary,
                                    iconColor: FlutterFlowTheme.of(context)
                                        .iconPrimary,
                                    iconSize: 14.0,
                                    waveColor: FlutterFlowTheme.of(context)
                                        .buttonPrimary2,
                                    idleColor: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    barWidth: 3.0,
                                    barGap: 5.0,
                                    verticalInset: 12.0,
                                    buttonSize: 44.0,
                                    buttonBgColor: FlutterFlowTheme.of(context)
                                        .buttonSecondaryDefault,
                                    buttonShadowColor:
                                        FlutterFlowTheme.of(context)
                                            .dropShadowS2,
                                    buttonBorderColor:
                                        FlutterFlowTheme.of(context)
                                            .strokeButtonSecondary,
                                  ),
                                ),
                              ),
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
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 4.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                  child: Text(
                                    valueOrDefault<String>(
                                      widget!.itemName,
                                      '--',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          color: widget!.itemNameFontColor,
                                          fontSize: widget!.itemNameFontSize,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ),
                                if (valueOrDefault<bool>(
                                  widget!.isContentRightSideIconCustomized,
                                  false,
                                ))
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      await widget.contentRightSideIconAction
                                          ?.call();
                                    },
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 4.0, 0.0),
                                          child: widget!.contentRightSideIcon!,
                                        ),
                                      ],
                                    ),
                                  ),
                                if (!valueOrDefault<bool>(
                                  widget!.isContentRightSideIconCustomized,
                                  true,
                                ))
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 4.0, 0.0),
                                        child: FaIcon(
                                          FontAwesomeIcons.clock,
                                          color: FlutterFlowTheme.of(context)
                                              .iconSecondary,
                                          size: 12.0,
                                        ),
                                      ),
                                      Text(
                                        valueOrDefault<String>(
                                          widget!.timeText,
                                          '--',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              color: widget!.timeColor,
                                              fontSize: widget!.timeFontSize,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                            Align(
                              alignment: AlignmentDirectional(-1.0, 0.0),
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
                                      fontSize: widget!.descriptionFontSize,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ),
                            if (widget!.showLinkButton)
                              Align(
                                alignment: AlignmentDirectional(-1.0, 0.0),
                                child: wrapWithModel(
                                  model: _model.primaryLinkButtonDynamicModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: PrimaryLinkButtonDynamicWidget(
                                    buttonName: widget!.linkButtonName,
                                    isDisabled: false,
                                    buttonFontSize: widget!.linkButtonFontSize,
                                    buttonIcon: Icon(
                                      Icons.chevron_right,
                                      color: FlutterFlowTheme.of(context)
                                          .buttonPrimary1,
                                      size: 16.0,
                                    ),
                                    isDisabledIcon: false,
                                    onTap: () async {
                                      await widget.onLinkButtonTapAction
                                          ?.call();
                                    },
                                  ),
                                ),
                              ),
                          ].divide(SizedBox(height: 8.0)),
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ),
            ].divide(SizedBox(height: 9.0)),
          ),
        ),
      ),
    );
  }
}

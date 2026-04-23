import '/badges/dot_badge_dynamic_color/dot_badge_dynamic_color_widget.dart';
import '/buttons/button/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_audio_player.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/image_and_video_content/media_control_bar/media_control_bar_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'large_single_newcourses_details_card_model.dart';
export 'large_single_newcourses_details_card_model.dart';

class LargeSingleNewcoursesDetailsCardWidget extends StatefulWidget {
  const LargeSingleNewcoursesDetailsCardWidget({
    super.key,
    this.videoUrl,
    this.image,
    this.modulesCount,
    this.description,
    this.discount,
    this.lessonsCount,
    this.price,
    this.originalPrice,
    this.buttonName,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonFontSize,
    this.onTap,
    this.timer,
    this.playbackSpeed,
    this.leadingIcon,
    this.trailingIcon,
    this.stepCount,
    this.currentStep,
    this.onPlay,
    this.playButtonIcon,
    bool? showMediaControl,
    this.audioURL,
  }) : this.showMediaControl = showMediaControl ?? false;

  final String? videoUrl;
  final String? image;
  final String? modulesCount;

  /// The course is based on bringing..
  final String? description;

  /// 30% off
  final String? discount;

  final String? lessonsCount;
  final String? price;
  final String? originalPrice;
  final String? buttonName;
  final double? buttonWidth;
  final double? buttonHeight;
  final double? buttonFontSize;
  final Future Function()? onTap;
  final double? timer;
  final double? playbackSpeed;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final int? stepCount;
  final int? currentStep;
  final Future Function()? onPlay;
  final Widget? playButtonIcon;
  final bool showMediaControl;
  final String? audioURL;

  @override
  State<LargeSingleNewcoursesDetailsCardWidget> createState() =>
      _LargeSingleNewcoursesDetailsCardWidgetState();
}

class _LargeSingleNewcoursesDetailsCardWidgetState
    extends State<LargeSingleNewcoursesDetailsCardWidget> {
  late LargeSingleNewcoursesDetailsCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => LargeSingleNewcoursesDetailsCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: 343.0,
      ),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 16.0,
            color: Color(0x0D000000),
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
          begin: AlignmentDirectional(0.0, 1.0),
          end: AlignmentDirectional(0, -1.0),
        ),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: Color(0x80FFFFFF),
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 16.0, 12.0, 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: double.infinity,
              height: 169.0,
              decoration: BoxDecoration(),
              child: Container(
                width: double.infinity,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      child: Builder(
                        builder: (context) {
                          if (widget!.videoUrl != null &&
                              widget!.videoUrl != '') {
                            return FlutterFlowVideoPlayer(
                              path: widget!.videoUrl!,
                              videoType: VideoType.network,
                              width: double.infinity,
                              height: double.infinity,
                              autoPlay: false,
                              looping: true,
                              showControls: true,
                              allowFullScreen: false,
                              allowPlaybackSpeedMenu: true,
                            );
                          } else {
                            return FlutterFlowAudioPlayer(
                              audio: Audio.network(
                                widget!.audioURL!,
                                metas: Metas(
                                  title: 'Title',
                                ),
                              ),
                              titleTextStyle: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                  ),
                              playbackDurationTextStyle:
                                  FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        letterSpacing: 0.0,
                                      ),
                              fillColor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              playbackButtonColor:
                                  FlutterFlowTheme.of(context).buttonPrimary1,
                              activeTrackColor:
                                  FlutterFlowTheme.of(context).buttonPrimary1,
                              inactiveTrackColor:
                                  FlutterFlowTheme.of(context).alternate,
                              elevation: 0.0,
                              playInBackground:
                                  PlayInBackground.disabledRestoreOnForeground,
                            );
                          }
                        },
                      ),
                    ),
                    if (false)
                      Align(
                        alignment: AlignmentDirectional(-1.0, 1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              8.0, 0.0, 0.0, 8.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              await widget.onPlay?.call();
                            },
                            child: Container(
                              width: 44.0,
                              height: 44.0,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Container(
                                  width: 36.0,
                                  height: 36.0,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF3F7FF),
                                    shape: BoxShape.circle,
                                  ),
                                  child: widget!.playButtonIcon!,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 4.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget!.showMediaControl == true)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 8.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: wrapWithModel(
                                    model: _model.mediaControlBarModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: MediaControlBarWidget(
                                      timer: widget!.timer,
                                      playbackSpeed: widget!.playbackSpeed,
                                      leadingIcon: widget!.leadingIcon,
                                      stepCount: widget!.stepCount,
                                      currentStep: widget!.currentStep,
                                      trailingIcon: widget!.trailingIcon,
                                      onTap: () async {
                                        await widget.onPlay?.call();
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                  child: Text(
                                    '\$${widget!.price}',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          fontSize: 18.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                  child: Text(
                                    '\$${widget!.originalPrice}',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          color: FlutterFlowTheme.of(context)
                                              .textSecondary,
                                          fontSize: 18.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                          decoration:
                                              TextDecoration.lineThrough,
                                        ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 8.0)),
                            ),
                            wrapWithModel(
                              model: _model.dotBadgeDynamicColorModel,
                              updateCallback: () => safeSetState(() {}),
                              child: DotBadgeDynamicColorWidget(
                                text: '${widget!.discount}% off',
                                buttonColor: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                textColor:
                                    FlutterFlowTheme.of(context).successText,
                              ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: Text(
                                valueOrDefault<String>(
                                  widget!.description,
                                  'Limited Time Offer',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .errorText,
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              '${widget!.modulesCount}  Modules',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            SizedBox(
                              height: 11.0,
                              child: VerticalDivider(
                                width: 1.0,
                                thickness: 1.0,
                                color: FlutterFlowTheme.of(context).gray300,
                              ),
                            ),
                            Text(
                              '${widget!.lessonsCount} Lessons',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            wrapWithModel(
                              model: _model.primaryButtonModel,
                              updateCallback: () => safeSetState(() {}),
                              child: PrimaryButtonWidget(
                                buttonWidth: widget!.buttonWidth,
                                buttonHeight: widget!.buttonHeight,
                                buttonName: widget!.buttonName,
                                isDisabled: false,
                                buttonFontSize: widget!.buttonFontSize,
                                onTap: () async {
                                  await widget.onTap?.call();
                                },
                              ),
                            ),
                          ],
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                  ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ].divide(SizedBox(height: 16.0)),
        ),
      ),
    );
  }
}

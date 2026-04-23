import '/buttons/button_round/default_button_round_white/default_button_round_white_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/image_and_video_content/media_control_bar/media_control_bar_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'large_single_course_video_card_model.dart';
export 'large_single_course_video_card_model.dart';

class LargeSingleCourseVideoCardWidget extends StatefulWidget {
  const LargeSingleCourseVideoCardWidget({
    super.key,
    this.videoUrl,
    this.image,
    this.timer,
    this.playbackSpeed,
    this.onPlay,
    this.leadingIcon,
    this.trailingIcon,
    this.stepCount,
    this.currentStep,
    bool? showMediaControl,
    this.audioURL,
    this.selectedTab,
  }) : this.showMediaControl = showMediaControl ?? false;

  final String? videoUrl;
  final String? image;
  final double? timer;
  final double? playbackSpeed;
  final Future Function()? onPlay;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final int? stepCount;
  final int? currentStep;
  final bool showMediaControl;
  final String? audioURL;
  final String? selectedTab;

  @override
  State<LargeSingleCourseVideoCardWidget> createState() =>
      _LargeSingleCourseVideoCardWidgetState();
}

class _LargeSingleCourseVideoCardWidgetState
    extends State<LargeSingleCourseVideoCardWidget> {
  late LargeSingleCourseVideoCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LargeSingleCourseVideoCardModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.generateAudioPlayer(
        widget!.audioURL!,
        _model.toggleAudioPlay,
      );
    });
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
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).bGFrameGradientTop,
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 16.0, 12.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 176.03,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Builder(
                builder: (context) {
                  if (widget!.selectedTab == 'Video') {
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
                      lazyLoad: false,
                      pauseOnNavigate: false,
                    );
                  } else {
                    return Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 12.0),
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    _model.toggleAudioPlay =
                                        !_model.toggleAudioPlay;
                                    safeSetState(() {});
                                  },
                                  child: wrapWithModel(
                                    model: _model.defaultButtonRoundWhiteModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: DefaultButtonRoundWhiteWidget(
                                      buttonDiameter: 44.0,
                                      buttonHeight: 44.0,
                                      isDisabled: true,
                                      buttonBorderColor:
                                          FlutterFlowTheme.of(context)
                                              .strokeTertiary,
                                      icon: Icon(
                                        FFIcons.kheadphones,
                                        color: FlutterFlowTheme.of(context)
                                            .iconSecondary,
                                        size: 20.0,
                                      ),
                                      onTap: () async {},
                                    ),
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 4.0),
                                    child: Text(
                                      'Listen to the Audio',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }
                },
              ),
            ),
            if (false)
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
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
                ].divide(SizedBox(width: 8.0)),
              ),
          ].divide(SizedBox(height: 12.0)),
        ),
      ),
    );
  }
}

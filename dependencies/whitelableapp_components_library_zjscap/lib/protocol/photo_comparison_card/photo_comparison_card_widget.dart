import '/badges/status_badge_colored_bg/status_badge_colored_bg_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'photo_comparison_card_model.dart';
export 'photo_comparison_card_model.dart';

class PhotoComparisonCardWidget extends StatefulWidget {
  const PhotoComparisonCardWidget({
    super.key,
    this.beforeLabel,
    this.videoUrl,
    this.beforeImage,
    this.afterLabel,
    this.afterImage,
    this.contanerBgColorLeft,
    this.contanerBgColorRight,
    this.containerGradientDegrees,
    this.borderColor,
  });

  final String? beforeLabel;
  final String? videoUrl;
  final String? beforeImage;
  final String? afterLabel;
  final String? afterImage;
  final Color? contanerBgColorLeft;
  final Color? contanerBgColorRight;
  final double? containerGradientDegrees;
  final Color? borderColor;

  @override
  State<PhotoComparisonCardWidget> createState() =>
      _PhotoComparisonCardWidgetState();
}

class _PhotoComparisonCardWidgetState extends State<PhotoComparisonCardWidget> {
  late PhotoComparisonCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PhotoComparisonCardModel());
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
            color: FlutterFlowTheme.of(context).dropShadowM,
            offset: Offset(
              4.0,
              4.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.contanerBgColorLeft,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.contanerBgColorRight,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(
              computeGradientAlignmentX(valueOrDefault<double>(
                widget!.containerGradientDegrees,
                270.0,
              )),
              computeGradientAlignmentY(valueOrDefault<double>(
                widget!.containerGradientDegrees,
                270.0,
              ))),
          end: AlignmentDirectional(
              -1 *
                  computeGradientAlignmentX(valueOrDefault<double>(
                    widget!.containerGradientDegrees,
                    270.0,
                  )),
              -1 *
                  computeGradientAlignmentY(valueOrDefault<double>(
                    widget!.containerGradientDegrees,
                    270.0,
                  ))),
        ),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 169.0,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: FlutterFlowTheme.of(context).strokePrimary,
                          ),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              width: double.infinity,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context)
                                      .strokePrimary,
                                ),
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
                                      autoPlay: true,
                                      looping: true,
                                      showControls: false,
                                      allowFullScreen: false,
                                      allowPlaybackSpeedMenu: false,
                                    );
                                  } else {
                                    return Padding(
                                      padding: EdgeInsets.all(1.0),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                        child: Image.network(
                                          valueOrDefault<String>(
                                            widget!.beforeImage,
                                            'https://plus.unsplash.com/premium_photo-1667807521536-bc35c8d8b64b?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                                          ),
                                          width: double.infinity,
                                          height: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 169.0,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.0),
                          border: Border.all(
                            color: FlutterFlowTheme.of(context).strokePrimary,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(-1.0, 1.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    8.0, 0.0, 0.0, 8.0),
                                child: wrapWithModel(
                                  model: _model.statusBadgeColoredBgModel1,
                                  updateCallback: () => safeSetState(() {}),
                                  child: StatusBadgeColoredBgWidget(
                                    status: widget!.beforeLabel!,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 169.0,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: FlutterFlowTheme.of(context).strokePrimary,
                          ),
                        ),
                        child: Stack(
                          children: [
                            Container(
                              width: double.infinity,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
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
                                      autoPlay: true,
                                      looping: true,
                                      showControls: false,
                                      allowFullScreen: false,
                                      allowPlaybackSpeedMenu: false,
                                    );
                                  } else {
                                    return Padding(
                                      padding: EdgeInsets.all(1.0),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(4.0),
                                        child: Image.network(
                                          valueOrDefault<String>(
                                            widget!.afterImage,
                                            'https://plus.unsplash.com/premium_photo-1667807521536-bc35c8d8b64b?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                                          ),
                                          width: double.infinity,
                                          height: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 169.0,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.0),
                          border: Border.all(
                            color: FlutterFlowTheme.of(context).strokePrimary,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(-1.0, 1.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    8.0, 0.0, 0.0, 8.0),
                                child: wrapWithModel(
                                  model: _model.statusBadgeColoredBgModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: StatusBadgeColoredBgWidget(
                                    status: widget!.afterLabel!,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ].divide(SizedBox(height: 8.0)),
        ),
      ),
    );
  }
}

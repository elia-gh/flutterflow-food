import '/badges/card_status_badge/card_status_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'prep_food_card_model.dart';
export 'prep_food_card_model.dart';

class PrepFoodCardWidget extends StatefulWidget {
  const PrepFoodCardWidget({
    super.key,
    required this.itemName,
    this.duration,
    this.percentageValue,
    this.status,
    this.videoUrl,
    this.onFavouriteTapAction,
    bool? isFavourite,
    this.image,
    this.rating,
    this.ingredientCount,
    this.firstButtonIconAction,
    this.secondButtonIconAction,
    this.thirdButtonAction,
    this.fourthButtonAction,
    this.fifthButtonAction,
    this.sixthButtonAction,
    this.bgColorLeft,
    this.bgColorRight,
  }) : this.isFavourite = isFavourite ?? false;

  final String? itemName;
  final int? duration;
  final double? percentageValue;
  final String? status;
  final String? videoUrl;
  final Future Function()? onFavouriteTapAction;
  final bool isFavourite;
  final String? image;
  final String? rating;
  final String? ingredientCount;
  final Future Function()? firstButtonIconAction;
  final Future Function()? secondButtonIconAction;
  final Future Function()? thirdButtonAction;
  final Future Function()? fourthButtonAction;
  final Future Function()? fifthButtonAction;
  final Future Function()? sixthButtonAction;
  final Color? bgColorLeft;
  final Color? bgColorRight;

  @override
  State<PrepFoodCardWidget> createState() => _PrepFoodCardWidgetState();
}

class _PrepFoodCardWidgetState extends State<PrepFoodCardWidget> {
  late PrepFoodCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrepFoodCardModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.isFavourite = widget!.isFavourite;
      safeSetState(() {});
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
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgColorLeft,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgColorRight,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(9.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              height: 169.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.0),
                border: Border.all(
                  color: Colors.transparent,
                  width: 2.0,
                ),
              ),
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).strokePrimary,
                        width: 2.0,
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
                              borderRadius: BorderRadius.circular(4.0),
                              child: Image.network(
                                widget!.image!,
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
                  Align(
                    alignment: AlignmentDirectional(1.0, -1.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 8.0, 0.0),
                      child: wrapWithModel(
                        model: _model.cardStatusBadgeModel,
                        updateCallback: () => safeSetState(() {}),
                        child: CardStatusBadgeWidget(
                          status: widget!.status!,
                          percentageValue: widget!.percentageValue!,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Align(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: Text(
                          valueOrDefault<String>(
                            widget!.itemName,
                            '--',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                    ].divide(SizedBox(height: 8.0)),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    _model.isFavourite = !_model.isFavourite;
                    safeSetState(() {});
                    await widget.onFavouriteTapAction?.call();
                  },
                  child: Icon(
                    Icons.favorite,
                    color: valueOrDefault<Color>(
                      _model.isFavourite
                          ? FlutterFlowTheme.of(context).progressAvoid
                          : FlutterFlowTheme.of(context).iconTertiary,
                      FlutterFlowTheme.of(context).iconTertiary,
                    ),
                    size: 24.0,
                  ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ].divide(SizedBox(height: 9.0)),
        ),
      ),
    );
  }
}

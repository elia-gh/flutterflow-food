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
import 'large_food_single_card_model.dart';
export 'large_food_single_card_model.dart';

class LargeFoodSingleCardWidget extends StatefulWidget {
  const LargeFoodSingleCardWidget({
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
    bool? isButtonsVisible,
    this.tabList,
  })  : this.isFavourite = isFavourite ?? false,
        this.isButtonsVisible = isButtonsVisible ?? true;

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
  final bool isButtonsVisible;
  final List<String>? tabList;

  @override
  State<LargeFoodSingleCardWidget> createState() =>
      _LargeFoodSingleCardWidgetState();
}

class _LargeFoodSingleCardWidgetState extends State<LargeFoodSingleCardWidget> {
  late LargeFoodSingleCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LargeFoodSingleCardModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.isFavourite = widget!.isFavourite;
      _model.isFirstTabSelected = true;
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
            blurRadius: 20.0,
            color: Color(0x1C0C3805),
            offset: Offset(
              0.0,
              10.0,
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
              decoration: BoxDecoration(),
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(4.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).strokePrimary,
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
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                      fontSize: 18.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              '${widget!.ingredientCount} ingredients',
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
                                    fontWeight: FontWeight.normal,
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
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Icon(
                                  Icons.access_time,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 14.0,
                                ),
                                Text(
                                  '${widget!.duration?.toString()} mins',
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
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                              ].divide(SizedBox(width: 4.0)),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                        if (widget!.isButtonsVisible)
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              if (valueOrDefault<bool>(
                                _model.isFirstTabSelected,
                                true,
                              ))
                                Container(
                                  width: 40.0,
                                  height: 40.0,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: FlutterFlowTheme.of(context)
                                            .dropShadowS2,
                                        offset: Offset(
                                          2.0,
                                          2.0,
                                        ),
                                      )
                                    ],
                                    gradient: LinearGradient(
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary1,
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary2
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      _model.selectedTab = 'firstTab';
                                      safeSetState(() {});
                                      await widget.firstButtonIconAction
                                          ?.call();
                                    },
                                    child: Icon(
                                      Icons.shopping_cart_outlined,
                                      color: _model.isFirstTabSelected
                                          ? FlutterFlowTheme.of(context)
                                              .iconPrimary
                                          : FlutterFlowTheme.of(context)
                                              .iconSecondary,
                                      size: 24.0,
                                    ),
                                  ),
                                ),
                              if (!_model.isFirstTabSelected)
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    _model.isSixthTabSelected = false;
                                    _model.isFirstTabSelected = true;
                                    _model.isSecondTabSelected = false;
                                    _model.isThirdTabSelected = false;
                                    _model.isFourthTabSelected = false;
                                    _model.isFifthTabSelected = false;
                                    safeSetState(() {});
                                    await widget.firstButtonIconAction?.call();
                                  },
                                  child: Icon(
                                    Icons.shopping_cart_outlined,
                                    color: _model.isFirstTabSelected
                                        ? FlutterFlowTheme.of(context)
                                            .iconPrimary
                                        : FlutterFlowTheme.of(context)
                                            .iconSecondary,
                                    size: 24.0,
                                  ),
                                ),
                              SizedBox(
                                height: 12.0,
                                child: VerticalDivider(
                                  width: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeTertiary,
                                ),
                              ),
                              if (valueOrDefault<bool>(
                                _model.isSecondTabSelected,
                                false,
                              ))
                                Container(
                                  width: 40.0,
                                  height: 40.0,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: FlutterFlowTheme.of(context)
                                            .dropShadowS2,
                                        offset: Offset(
                                          2.0,
                                          2.0,
                                        ),
                                      )
                                    ],
                                    gradient: LinearGradient(
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary1,
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary2
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      _model.isSixthTabSelected = false;
                                      _model.isFirstTabSelected = false;
                                      _model.isSecondTabSelected = true;
                                      _model.isThirdTabSelected = false;
                                      _model.isFourthTabSelected = false;
                                      _model.isFifthTabSelected = false;
                                      safeSetState(() {});
                                      await widget.secondButtonIconAction
                                          ?.call();
                                    },
                                    child: Icon(
                                      Icons.info_outline,
                                      color: _model.isSecondTabSelected
                                          ? FlutterFlowTheme.of(context)
                                              .iconPrimary
                                          : FlutterFlowTheme.of(context)
                                              .iconSecondary,
                                      size: 24.0,
                                    ),
                                  ),
                                ),
                              if (!valueOrDefault<bool>(
                                _model.isSecondTabSelected,
                                true,
                              ))
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    _model.isSixthTabSelected = false;
                                    _model.isFirstTabSelected = false;
                                    _model.isSecondTabSelected = true;
                                    _model.isThirdTabSelected = false;
                                    _model.isFourthTabSelected = false;
                                    _model.isFifthTabSelected = false;
                                    safeSetState(() {});
                                    await widget.secondButtonIconAction?.call();
                                  },
                                  child: Icon(
                                    Icons.info_outline,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 24.0,
                                  ),
                                ),
                              SizedBox(
                                height: 12.0,
                                child: VerticalDivider(
                                  width: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeTertiary,
                                ),
                              ),
                              if (valueOrDefault<bool>(
                                _model.isThirdTabSelected,
                                false,
                              ))
                                Container(
                                  width: 40.0,
                                  height: 40.0,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: FlutterFlowTheme.of(context)
                                            .dropShadowS2,
                                        offset: Offset(
                                          2.0,
                                          2.0,
                                        ),
                                      )
                                    ],
                                    gradient: LinearGradient(
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary1,
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary2
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      await widget.thirdButtonAction?.call();
                                      _model.isSixthTabSelected = false;
                                      _model.isFirstTabSelected = false;
                                      _model.isSecondTabSelected = false;
                                      _model.isThirdTabSelected = true;
                                      _model.isFourthTabSelected = false;
                                      _model.isFifthTabSelected = false;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.bar_chart,
                                      color: _model.isThirdTabSelected
                                          ? FlutterFlowTheme.of(context)
                                              .iconPrimary
                                          : FlutterFlowTheme.of(context)
                                              .iconSecondary,
                                      size: 24.0,
                                    ),
                                  ),
                                ),
                              if (!valueOrDefault<bool>(
                                _model.isThirdTabSelected,
                                true,
                              ))
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    _model.isSixthTabSelected = false;
                                    _model.isFirstTabSelected = false;
                                    _model.isSecondTabSelected = false;
                                    _model.isThirdTabSelected = true;
                                    _model.isFourthTabSelected = false;
                                    _model.isFifthTabSelected = false;
                                    safeSetState(() {});
                                    await widget.thirdButtonAction?.call();
                                  },
                                  child: Icon(
                                    Icons.bar_chart,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 24.0,
                                  ),
                                ),
                              SizedBox(
                                height: 12.0,
                                child: VerticalDivider(
                                  width: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeTertiary,
                                ),
                              ),
                              if (valueOrDefault<bool>(
                                _model.isFourthTabSelected,
                                false,
                              ))
                                Container(
                                  width: 40.0,
                                  height: 40.0,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: FlutterFlowTheme.of(context)
                                            .dropShadowS2,
                                        offset: Offset(
                                          2.0,
                                          2.0,
                                        ),
                                      )
                                    ],
                                    gradient: LinearGradient(
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary1,
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary2
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Visibility(
                                    visible: false,
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        _model.isSixthTabSelected = false;
                                        _model.isFirstTabSelected = false;
                                        _model.isSecondTabSelected = false;
                                        _model.isThirdTabSelected = false;
                                        _model.isFourthTabSelected = true;
                                        _model.isFifthTabSelected = false;
                                        safeSetState(() {});
                                        await widget.fourthButtonAction?.call();
                                      },
                                      child: Icon(
                                        FFIcons.kforkKnife,
                                        color: _model.isFourthTabSelected
                                            ? FlutterFlowTheme.of(context)
                                                .iconPrimary
                                            : FlutterFlowTheme.of(context)
                                                .iconSecondary,
                                        size: 24.0,
                                      ),
                                    ),
                                  ),
                                ),
                              if (false)
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    _model.isSixthTabSelected = false;
                                    _model.isFirstTabSelected = false;
                                    _model.isSecondTabSelected = false;
                                    _model.isThirdTabSelected = false;
                                    _model.isFourthTabSelected = true;
                                    _model.isFifthTabSelected = false;
                                    safeSetState(() {});
                                    await widget.fourthButtonAction?.call();
                                  },
                                  child: Icon(
                                    FFIcons.kforkKnife,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 24.0,
                                  ),
                                ),
                              if (false)
                                SizedBox(
                                  height: 12.0,
                                  child: VerticalDivider(
                                    width: 1.0,
                                    thickness: 1.0,
                                    color: FlutterFlowTheme.of(context)
                                        .strokeTertiary,
                                  ),
                                ),
                              if (valueOrDefault<bool>(
                                _model.isFifthTabSelected,
                                false,
                              ))
                                Container(
                                  width: 40.0,
                                  height: 40.0,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: FlutterFlowTheme.of(context)
                                            .dropShadowS2,
                                        offset: Offset(
                                          2.0,
                                          2.0,
                                        ),
                                      )
                                    ],
                                    gradient: LinearGradient(
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary1,
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary2
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Visibility(
                                    visible: false,
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        _model.isSixthTabSelected = false;
                                        _model.isFirstTabSelected = false;
                                        _model.isSecondTabSelected = false;
                                        _model.isThirdTabSelected = false;
                                        _model.isFourthTabSelected = false;
                                        _model.isFifthTabSelected = true;
                                        safeSetState(() {});
                                        await widget.fifthButtonAction?.call();
                                      },
                                      child: Icon(
                                        Icons.calendar_today_outlined,
                                        color: _model.isFifthTabSelected
                                            ? FlutterFlowTheme.of(context)
                                                .iconPrimary
                                            : FlutterFlowTheme.of(context)
                                                .iconSecondary,
                                        size: 24.0,
                                      ),
                                    ),
                                  ),
                                ),
                              if (false)
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    _model.isSixthTabSelected = false;
                                    _model.isFirstTabSelected = false;
                                    _model.isSecondTabSelected = false;
                                    _model.isThirdTabSelected = false;
                                    _model.isFourthTabSelected = false;
                                    _model.isFifthTabSelected = true;
                                    safeSetState(() {});
                                    await widget.fifthButtonAction?.call();
                                  },
                                  child: Icon(
                                    Icons.calendar_today_outlined,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 24.0,
                                  ),
                                ),
                              if (false)
                                SizedBox(
                                  height: 12.0,
                                  child: VerticalDivider(
                                    width: 1.0,
                                    thickness: 1.0,
                                    color: FlutterFlowTheme.of(context)
                                        .strokeTertiary,
                                  ),
                                ),
                              if (valueOrDefault<bool>(
                                _model.isSixthTabSelected,
                                false,
                              ))
                                Container(
                                  width: 40.0,
                                  height: 40.0,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: FlutterFlowTheme.of(context)
                                            .dropShadowS2,
                                        offset: Offset(
                                          2.0,
                                          2.0,
                                        ),
                                      )
                                    ],
                                    gradient: LinearGradient(
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary1,
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary2
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      _model.isSixthTabSelected = true;
                                      _model.isFirstTabSelected = false;
                                      _model.isSecondTabSelected = false;
                                      _model.isThirdTabSelected = false;
                                      _model.isFourthTabSelected = false;
                                      _model.isFifthTabSelected = false;
                                      safeSetState(() {});
                                      await widget.sixthButtonAction?.call();
                                    },
                                    child: Icon(
                                      Icons.ios_share_rounded,
                                      color: _model.isSixthTabSelected
                                          ? FlutterFlowTheme.of(context)
                                              .iconPrimary
                                          : FlutterFlowTheme.of(context)
                                              .iconSecondary,
                                      size: 24.0,
                                    ),
                                  ),
                                ),
                              if (!valueOrDefault<bool>(
                                _model.isSixthTabSelected,
                                true,
                              ))
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    _model.isSixthTabSelected = true;
                                    _model.isFirstTabSelected = false;
                                    _model.isSecondTabSelected = false;
                                    _model.isThirdTabSelected = false;
                                    _model.isFourthTabSelected = false;
                                    _model.isFifthTabSelected = false;
                                    safeSetState(() {});
                                    await widget.sixthButtonAction?.call();
                                  },
                                  child: Icon(
                                    Icons.ios_share_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 24.0,
                                  ),
                                ),
                            ].divide(SizedBox(width: 8.0)),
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
                      size: 20.0,
                    ),
                  ),
                ].divide(SizedBox(width: 8.0)),
              ),
            ),
          ].divide(SizedBox(height: 9.0)),
        ),
      ),
    );
  }
}

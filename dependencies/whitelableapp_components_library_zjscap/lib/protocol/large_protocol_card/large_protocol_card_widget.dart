import '/badges/protocol_card_badge/protocol_card_badge_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'large_protocol_card_model.dart';
export 'large_protocol_card_model.dart';

class LargeProtocolCardWidget extends StatefulWidget {
  const LargeProtocolCardWidget({
    super.key,
    required this.itemName,
    this.duration,
    this.percentageValue,
    this.status,
    this.videoUrl,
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
    this.sectionIcon,
    this.sectionTitle,
    this.browseButtonAction,
    this.badgeSize,
  }) : this.isButtonsVisible = isButtonsVisible ?? true;

  final String? itemName;
  final int? duration;
  final double? percentageValue;
  final String? status;
  final String? videoUrl;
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

  /// For section titles like "Lunch", etc.
  final Widget? sectionIcon;

  final String? sectionTitle;
  final Future Function()? browseButtonAction;
  final double? badgeSize;

  @override
  State<LargeProtocolCardWidget> createState() =>
      _LargeProtocolCardWidgetState();
}

class _LargeProtocolCardWidgetState extends State<LargeProtocolCardWidget> {
  late LargeProtocolCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LargeProtocolCardModel());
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
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(8.0, 16.0, 8.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                wrapWithModel(
                  model: _model.iconButtonModel,
                  updateCallback: () => safeSetState(() {}),
                  child: IconButtonWidget(
                    buttonDiameter: 28.0,
                    borderColor:
                        FlutterFlowTheme.of(context).strokeButtonSecondary,
                    innerPadding: 1.0,
                    buttonColor: FlutterFlowTheme.of(context).bGCardPrimary1,
                    isGradient: true,
                    buttonIcon: Icon(
                      Icons.wb_sunny_outlined,
                      color: FlutterFlowTheme.of(context).iconSecondary,
                      size: 12.0,
                    ),
                    isDisabled: false,
                    onTapAction: () async {},
                  ),
                ),
                Text(
                  valueOrDefault<String>(
                    widget!.sectionTitle,
                    'Lunch',
                  ),
                  style: FlutterFlowTheme.of(context).headlineMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: FlutterFlowTheme.of(context).textPrimary,
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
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
                      color: Colors.transparent,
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
                                valueOrDefault<String>(
                                  widget!.image,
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
                  Align(
                    alignment: AlignmentDirectional(1.0, -1.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 8.0, 0.0),
                      child: wrapWithModel(
                        model: _model.protocolCardBadgeModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ProtocolCardBadgeWidget(
                          percentageValue: 12.0,
                          status: widget!.status,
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
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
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
                                        .textSecondary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    lineHeight: 1.0,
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
                                  size: 16.0,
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
                                            .textSecondary,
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
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.firstButtonIconAction?.call();
                                },
                                child: Icon(
                                  Icons.shopping_cart_outlined,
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
                                  color: FlutterFlowTheme.of(context).gray300,
                                ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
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
                                  color: FlutterFlowTheme.of(context).gray300,
                                ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.thirdButtonAction?.call();
                                },
                                child: Icon(
                                  Icons.bar_chart_sharp,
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
                                  color: FlutterFlowTheme.of(context).gray300,
                                ),
                              ),
                              if (false)
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    await widget.fourthButtonAction?.call();
                                  },
                                  child: Icon(
                                    Icons.shopping_cart_outlined,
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
                                    color: FlutterFlowTheme.of(context).gray300,
                                  ),
                                ),
                              if (false)
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    await widget.fifthButtonAction?.call();
                                  },
                                  child: Icon(
                                    Icons.shopping_cart_outlined,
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
                                    color: FlutterFlowTheme.of(context).gray300,
                                  ),
                                ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.sixthButtonAction?.call();
                                },
                                child: FaIcon(
                                  FontAwesomeIcons.share,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 20.0,
                                ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            await widget.browseButtonAction?.call();
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              GradientText(
                                'Browse',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: Colors.transparent,
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                colors: [
                                  FlutterFlowTheme.of(context)
                                      .buttonPrimaryDefault2,
                                  FlutterFlowTheme.of(context)
                                      .buttonPrimaryDefault
                                ],
                                gradientDirection: GradientDirection.ltr,
                                gradientType: GradientType.linear,
                              ),
                              Icon(
                                Icons.autorenew_sharp,
                                color: FlutterFlowTheme.of(context)
                                    .buttonPrimaryDefault,
                                size: 16.0,
                              ),
                              SizedBox(
                                height: 11.0,
                                child: VerticalDivider(
                                  width: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context).gray300,
                                ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                        ),
                      ].divide(SizedBox(height: 8.0)),
                    ),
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

import '/badges/dot_style_badge_white/dot_style_badge_white_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'medium_list_card_model.dart';
export 'medium_list_card_model.dart';

class MediumListCardWidget extends StatefulWidget {
  const MediumListCardWidget({
    super.key,
    required this.type,
    required this.imageSize,
    required this.imageRadius,
    required this.image,
    required this.itemName,
    this.foodStatus,
    this.reps,
    this.duration,
    this.rest,
    this.percentageValue,
    required this.screenBackground,
    this.onFavouriteTapAction,
    this.onMoreTapAction,
    this.onSettingsTapAction,
    this.onCardTapAction,
    bool? showSettingsIcon,
    bool? showProgressBar,
    this.durationUnit,
  })  : this.showSettingsIcon = showSettingsIcon ?? false,
        this.showProgressBar = showProgressBar ?? false;

  final String? type;
  final double? imageSize;
  final double? imageRadius;
  final String? image;
  final String? itemName;
  final String? foodStatus;
  final int? reps;
  final int? duration;
  final int? rest;
  final double? percentageValue;
  final Color? screenBackground;
  final Future Function()? onFavouriteTapAction;
  final Future Function()? onMoreTapAction;
  final Future Function()? onSettingsTapAction;
  final Future Function()? onCardTapAction;
  final bool showSettingsIcon;
  final bool showProgressBar;
  final String? durationUnit;

  @override
  State<MediumListCardWidget> createState() => _MediumListCardWidgetState();
}

class _MediumListCardWidgetState extends State<MediumListCardWidget> {
  late MediumListCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MediumListCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return
        // type = foodlist/exerciselibrary/exercise/client
        InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onCardTapAction?.call();
      },
      child: Container(
        width: MediaQuery.sizeOf(context).width * 1.0,
        decoration: BoxDecoration(
          color: valueOrDefault<Color>(
            widget!.screenBackground,
            Color(0xFFDDEBFD),
          ),
          boxShadow: [
            BoxShadow(
              blurRadius: 14.0,
              color: Color(0x1C0C3805),
              offset: Offset(
                0.0,
                10.0,
              ),
            )
          ],
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: Color(0x80FFFFFF),
            width: 2.0,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).cardBg,
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6.0),
                  child: Container(
                    width: widget!.imageSize,
                    height: widget!.imageSize,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6.0),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(1.3),
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.circular(valueOrDefault<double>(
                          (widget!.imageRadius!) / 2,
                          0.0,
                        )),
                        child: Image.network(
                          widget!.image!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Align(
                              alignment: AlignmentDirectional(-1.0, 0.0),
                              child: Text(
                                valueOrDefault<String>(
                                  widget!.itemName,
                                  '--',
                                ).maybeHandleOverflow(
                                  maxChars: 18,
                                  replacement: '…',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .textPrimary,
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      lineHeight: 1.5,
                                    ),
                              ),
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
                                    : FlutterFlowTheme.of(context).icon,
                                FlutterFlowTheme.of(context).icon,
                              ),
                              size: 24.0,
                            ),
                          ),
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              await widget.onMoreTapAction?.call();
                            },
                            child: Icon(
                              Icons.more_vert,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 24.0,
                            ),
                          ),
                        ],
                      ),
                      if (widget!.showProgressBar)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              flex: 1,
                              child: LinearPercentIndicator(
                                percent: (widget!.percentageValue!) / 100,
                                lineHeight: 20.0,
                                animation: true,
                                animateFromLastPercent: true,
                                progressColor: valueOrDefault<Color>(
                                  () {
                                    if (widget!.foodStatus == 'Excellent') {
                                      return FlutterFlowTheme.of(context)
                                          .badgeGreen;
                                    } else if ((widget!.foodStatus ==
                                            'Sometimes') ||
                                        (widget!.foodStatus == 'Poor')) {
                                      return FlutterFlowTheme.of(context)
                                          .warningText;
                                    } else if (widget!.foodStatus == 'Avoid') {
                                      return FlutterFlowTheme.of(context)
                                          .errorText;
                                    } else if (widget!.foodStatus ==
                                        'Insight') {
                                      return FlutterFlowTheme.of(context)
                                          .infoSecondary;
                                    } else {
                                      return FlutterFlowTheme.of(context)
                                          .badgeGreen;
                                    }
                                  }(),
                                  FlutterFlowTheme.of(context).badgeGreen,
                                ),
                                center: Text(
                                  widget!.foodStatus!,
                                  textAlign: TextAlign.start,
                                  style: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        color: Colors.white,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                                barRadius: Radius.circular(20.0),
                                padding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        ),
                      if (!widget!.showProgressBar)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            if ((widget!.type == 'foodlist') ||
                                (widget!.type == 'exerciselibrary'))
                              wrapWithModel(
                                model: _model.dotStyleBadgeWhiteModel,
                                updateCallback: () => safeSetState(() {}),
                                child: DotStyleBadgeWhiteWidget(
                                  value: widget!.foodStatus,
                                ),
                              ),
                            Text(
                              '${valueOrDefault<String>(
                                formatNumber(
                                  widget!.percentageValue,
                                  formatType: FormatType.custom,
                                  format: '###',
                                  locale: '',
                                ),
                                '0',
                              )}% matches',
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

                      // only show when type is exerciselibrary/exercise/client
                      if ((widget!.type == 'exerciselibrary') ||
                          (widget!.type == 'exercise') ||
                          (widget!.type == 'client'))
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if (widget!.reps != 0)
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Icon(
                                          Icons.balance_sharp,
                                          color: FlutterFlowTheme.of(context)
                                              .iconSecondary,
                                          size: 14.0,
                                        ),
                                        Text(
                                          (widget!.type == 'exercise') ||
                                                  (widget!.type == 'client')
                                              ? '${valueOrDefault<String>(
                                                  widget!.reps?.toString(),
                                                  '0',
                                                )} reps'
                                              : '87% matches',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                package:
                                                    'whitelableapp_components_library_zjscap',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                fontSize: 12.0,
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 4.0)),
                                    ),
                                  SizedBox(
                                    height: 11.0,
                                    child: VerticalDivider(
                                      width: 1.0,
                                      thickness: 1.0,
                                      color:
                                          FlutterFlowTheme.of(context).gray300,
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
                                        '${valueOrDefault<String>(
                                          widget!.duration?.toString(),
                                          '0',
                                        )} ${valueOrDefault<String>(
                                          widget!.durationUnit,
                                          'secs',
                                        )}',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ].divide(SizedBox(width: 4.0)),
                                  ),
                                  if ((widget!.type == 'exercise') ||
                                      (widget!.type == 'client'))
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        SizedBox(
                                          height: 11.0,
                                          child: VerticalDivider(
                                            width: 1.0,
                                            thickness: 1.0,
                                            color: FlutterFlowTheme.of(context)
                                                .gray300,
                                          ),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Text(
                                              '${valueOrDefault<String>(
                                                widget!.rest?.toString(),
                                                '0',
                                              )}s rest',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ].divide(SizedBox(width: 4.0)),
                                        ),
                                      ].divide(SizedBox(width: 8.0)),
                                    ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ),
                            if (widget!.showSettingsIcon)
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.onSettingsTapAction?.call();
                                },
                                child: Icon(
                                  Icons.more_vert,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 20.0,
                                ),
                              ),
                          ],
                        ),
                    ].divide(SizedBox(height: 6.0)),
                  ),
                ),
              ].divide(SizedBox(width: 14.0)),
            ),
          ),
        ),
      ),
    );
  }
}

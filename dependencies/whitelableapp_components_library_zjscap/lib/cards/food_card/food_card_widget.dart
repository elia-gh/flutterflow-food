import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'food_card_model.dart';
export 'food_card_model.dart';

class FoodCardWidget extends StatefulWidget {
  const FoodCardWidget({
    super.key,
    required this.imageSize,
    required this.imageRadius,
    required this.image,
    required this.itemName,
    this.foodStatus,
    this.progressValue,
    this.onFavouriteTapAction,
    this.onCardTapAction,
    bool? isFavourite,
    this.subtextColor,
    this.subText,
    bool? favIconAppear,
    this.bgGradientLeft,
    this.bgGradientRight,
  })  : this.isFavourite = isFavourite ?? false,
        this.favIconAppear = favIconAppear ?? true;

  final double? imageSize;
  final double? imageRadius;
  final String? image;
  final String? itemName;
  final String? foodStatus;
  final double? progressValue;
  final Future Function()? onFavouriteTapAction;
  final Future Function()? onCardTapAction;
  final bool isFavourite;
  final Color? subtextColor;
  final String? subText;
  final bool favIconAppear;
  final Color? bgGradientLeft;
  final Color? bgGradientRight;

  @override
  State<FoodCardWidget> createState() => _FoodCardWidgetState();
}

class _FoodCardWidgetState extends State<FoodCardWidget> {
  late FoodCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodCardModel());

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
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onCardTapAction?.call();
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: FlutterFlowTheme.of(context).dropShadowS2,
              offset: Offset(
                2.0,
                2.0,
              ),
              spreadRadius: 0.0,
            )
          ],
          gradient: LinearGradient(
            colors: [
              valueOrDefault<Color>(
                widget!.bgGradientLeft,
                FlutterFlowTheme.of(context).bGCardPrimary1,
              ),
              valueOrDefault<Color>(
                widget!.bgGradientRight,
                FlutterFlowTheme.of(context).bGCardPrimary2,
              )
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
          padding: EdgeInsets.all(8.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6.0),
                child: Container(
                  width: widget!.imageSize,
                  height: widget!.imageSize,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).strokeWhite,
                    borderRadius: BorderRadius.circular(6.0),
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokeWhite,
                    ),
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            valueOrDefault<String>(
                              widget!.itemName,
                              '--',
                            ).maybeHandleOverflow(
                              maxChars: 30,
                              replacement: '…',
                            ),
                            maxLines: 1,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color:
                                      FlutterFlowTheme.of(context).textPrimary,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                  lineHeight: 1.5,
                                ),
                          ),
                        ),
                        if (widget!.favIconAppear == true)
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
                      ].divide(SizedBox(width: 4.0)),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          flex: 1,
                          child: LinearPercentIndicator(
                            percent: widget!.progressValue!,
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
                                } else if ((widget!.foodStatus == 'Avoid') ||
                                    (widget!.foodStatus == 'Strongly avoid') ||
                                    (widget!.foodStatus == 'Always avoid')) {
                                  return FlutterFlowTheme.of(context).errorText;
                                } else if (widget!.foodStatus == 'Insight') {
                                  return FlutterFlowTheme.of(context)
                                      .infoSecondary;
                                } else {
                                  return FlutterFlowTheme.of(context)
                                      .badgeGreen;
                                }
                              }(),
                              FlutterFlowTheme.of(context).badgeGreen,
                            ),
                            backgroundColor: () {
                              if (widget!.foodStatus == 'Excellent') {
                                return FlutterFlowTheme.of(context).green350;
                              } else if (widget!.foodStatus == 'Sometimes') {
                                return FlutterFlowTheme.of(context).orange350;
                              } else if (widget!.foodStatus == 'Avoid') {
                                return FlutterFlowTheme.of(context).red350;
                              } else {
                                return FlutterFlowTheme.of(context)
                                    .progressBarNotActive;
                              }
                            }(),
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
                    if (widget!.subText != null && widget!.subText != '')
                      Align(
                        alignment: AlignmentDirectional(-1.0, 0.0),
                        child: Text(
                          valueOrDefault<String>(
                            widget!.subText,
                            '--',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: widget!.subtextColor,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                      ),
                  ].divide(SizedBox(height: 6.0)),
                ),
              ),
            ].divide(SizedBox(width: 14.0)),
          ),
        ),
      ),
    );
  }
}

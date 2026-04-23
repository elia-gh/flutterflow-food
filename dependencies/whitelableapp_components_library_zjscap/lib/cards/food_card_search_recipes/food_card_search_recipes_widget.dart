import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'food_card_search_recipes_model.dart';
export 'food_card_search_recipes_model.dart';

class FoodCardSearchRecipesWidget extends StatefulWidget {
  const FoodCardSearchRecipesWidget({
    super.key,
    double? imageSize,
    double? imageRadius,
    required this.image,
    required this.itemName,
    this.foodStatus,
    this.progressValue,
    this.duration,
    String? ingredientCount,
    this.onCardTapAction,
    this.itemNameMaxChar,
    this.favOntapAction,
    this.moreOnTapAction,
    bool? showFavIcon,
    bool? showMenuIcon,
  })  : this.imageSize = imageSize ?? 64.0,
        this.imageRadius = imageRadius ?? 6.0,
        this.ingredientCount = ingredientCount ?? '1',
        this.showFavIcon = showFavIcon ?? false,
        this.showMenuIcon = showMenuIcon ?? false;

  final double imageSize;
  final double imageRadius;
  final String? image;
  final String? itemName;
  final String? foodStatus;
  final double? progressValue;
  final int? duration;
  final String ingredientCount;
  final Future Function()? onCardTapAction;
  final int? itemNameMaxChar;
  final Future Function()? favOntapAction;
  final Future Function()? moreOnTapAction;
  final bool showFavIcon;
  final bool showMenuIcon;

  @override
  State<FoodCardSearchRecipesWidget> createState() =>
      _FoodCardSearchRecipesWidgetState();
}

class _FoodCardSearchRecipesWidgetState
    extends State<FoodCardSearchRecipesWidget> {
  late FoodCardSearchRecipesModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodCardSearchRecipesModel());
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
          padding: EdgeInsets.all(12.0),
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
                        widget!.imageRadius / 2,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                              maxChars: valueOrDefault<int>(
                                widget!.itemNameMaxChar,
                                0,
                              ),
                              replacement: '…',
                            ),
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
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            if (widget!.showFavIcon)
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.favOntapAction?.call();
                                },
                                child: Icon(
                                  Icons.favorite,
                                  color: FlutterFlowTheme.of(context)
                                      .iconTertiaryColor,
                                  size: 24.0,
                                ),
                              ),
                            if (widget!.showMenuIcon)
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.moreOnTapAction?.call();
                                },
                                child: Icon(
                                  Icons.more_vert,
                                  color: FlutterFlowTheme.of(context)
                                      .iconTertiaryColor,
                                  size: 24.0,
                                ),
                              ),
                          ].divide(SizedBox(width: 4.0)),
                        ),
                      ].divide(SizedBox(width: 4.0)),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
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
                                } else if (widget!.foodStatus == 'Avoid') {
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
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text(
                          '${widget!.ingredientCount} Ingredients',
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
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
                            color: FlutterFlowTheme.of(context).strokeTertiary,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Icon(
                              Icons.access_time,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 14.0,
                            ),
                            Text(
                              '${valueOrDefault<String>(
                                widget!.duration?.toString(),
                                '0',
                              )}m',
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
                      ].divide(SizedBox(width: 12.0)),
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

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:whitelableapp_components_library_zjscap/cards/food_single_item/food_single_item_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/useful_tips_default/useful_tips_default_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/graphs/rating_list_item/rating_list_item_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/list_items/nutrition_breakdown_list/nutrition_breakdown_list_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_food_macros/subcard_food_macros_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'food_single_item_detail_component_model.dart';
export 'food_single_item_detail_component_model.dart';

class FoodSingleItemDetailComponentWidget extends StatefulWidget {
  const FoodSingleItemDetailComponentWidget({
    super.key,
    required this.foodId,
    required this.calories,
    required this.carbsContent,
    required this.fatContent,
    required this.proteinContent,
    required this.vitaminsContent,
    required this.mineralContent,
    bool? isFavorite,
    this.header,
    this.foodRecipeListRedirectionAction,
  }) : this.isFavorite = isFavorite ?? false;

  final int? foodId;
  final String? calories;
  final dynamic carbsContent;
  final dynamic fatContent;
  final dynamic proteinContent;
  final dynamic vitaminsContent;
  final dynamic mineralContent;
  final bool isFavorite;
  final Widget Function()? header;
  final Future Function()? foodRecipeListRedirectionAction;

  @override
  State<FoodSingleItemDetailComponentWidget> createState() =>
      _FoodSingleItemDetailComponentWidgetState();
}

class _FoodSingleItemDetailComponentWidgetState
    extends State<FoodSingleItemDetailComponentWidget> {
  late FoodSingleItemDetailComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodSingleItemDetailComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.foodId = widget.foodId;
      _model.calories = widget.calories;
      _model.carbsContent = widget.carbsContent;
      _model.fatContent = widget.fatContent;
      _model.proteinContent = widget.proteinContent;
      _model.vitaminsContent = widget.vitaminsContent;
      _model.mineralContent = widget.mineralContent;
      _model.isFavorite = widget.isFavorite;
      safeSetState(() {});
      _model.singleFoodItem = await FoodGuideGroup.getSingleFoodCall.call(
        id: widget.foodId?.toString(),
      );

      if ((_model.singleFoodItem?.succeeded ?? true)) {
        _model.isLocalFavorite = (int input) {
          return input == 1 ? true : false;
        }(getJsonField(
          (_model.singleFoodItem?.jsonBody ?? ''),
          r'''$.user_fav''',
        ));
        safeSetState(() {});
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ApiCallResponse>(
      future: FoodGuideGroup.getSingleFoodCall.call(
        id: widget.foodId?.toString(),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Center(
            child: SizedBox(
              width: 50.0,
              height: 50.0,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  FlutterFlowTheme.of(context).buttonPrimary1,
                ),
              ),
            ),
          );
        }
        final containerGetSingleFoodResponse = snapshot.data!;

        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FlutterFlowTheme.of(context).bGGradientTop2,
                FlutterFlowTheme.of(context).bGGradientBottom2
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(0.0, -1.0),
              end: AlignmentDirectional(0, 1.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: Builder(builder: (_) {
                        return widget.header != null
                            ? widget.header!()
                            : SizedBox.shrink();
                      }),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 10.0, 16.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: whitelableapp_components_library_zjscap_util
                          .wrapWithModel(
                        model: _model.foodSingleItemModel,
                        updateCallback: () => safeSetState(() {}),
                        child: whitelableapp_components_library_zjscap
                            .FoodSingleItemWidget(
                          title: FoodGuideGroup.getSingleFoodCall.foodName(
                            containerGetSingleFoodResponse.jsonBody,
                          )!,
                          image: FoodGuideGroup.getSingleFoodCall.image(
                            containerGetSingleFoodResponse.jsonBody,
                          )!,
                          status: (String input) {
                            return input.toLowerCase().replaceFirstMapped(
                                RegExp(r'^\w'),
                                (m) => m.group(0)!.toUpperCase());
                          }(FoodGuideGroup.getSingleFoodCall.userImportantText(
                            containerGetSingleFoodResponse.jsonBody,
                          )!),
                          percentageValue: (functions
                                      .getFoodImportancePercentage(getJsonField(
                                    containerGetSingleFoodResponse.jsonBody,
                                    r'''$.user_importance_val''',
                                  )) *
                                  100)
                              .toDouble(),
                          isFavourite: _model.isLocalFavorite!,
                          favoriteIconAction: () async {
                            if (_model.isFavorite!) {
                              _model.apiResultbxw = await FoodGuideGroup
                                  .removeFavouriteRecipeForUserCall
                                  .call(
                                id: widget.foodId,
                              );

                              _model.isLocalFavorite = false;
                              safeSetState(() {});
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Alert'),
                                    content:
                                        Text('Removed from Favorites list!'),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(alertDialogContext),
                                        child: Text('Ok'),
                                      ),
                                    ],
                                  );
                                },
                              );
                              _model.isFavorite = false;
                              safeSetState(() {});
                            } else {
                              _model.apiResultych = await FoodGuideGroup
                                  .saveFavFoodToUserCall
                                  .call(
                                id: widget.foodId,
                              );

                              _model.isLocalFavorite = true;
                              safeSetState(() {});
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Added to Favorites list!'),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(alertDialogContext),
                                        child: Text('Ok'),
                                      ),
                                    ],
                                  );
                                },
                              );
                              _model.isFavorite = true;
                              safeSetState(() {});
                            }

                            safeSetState(() {});
                          },
                          informationIconAction: () async {
                            _model.selectedTab = 'about';
                            safeSetState(() {});
                          },
                          shoppingTipsIconAction: () async {
                            _model.selectedTab = 'shopping_tips';
                            safeSetState(() {});
                          },
                          graphIconAction: () async {
                            _model.selectedTab = 'graph';
                            safeSetState(() {});
                          },
                          unpreferredFoodIconAction: () async {
                            _model.markAsAllergySuccessful =
                                await FoodListNewGroup
                                    .pOSTFoodComponentMarkAsAllergyCall
                                    .call(
                              id: widget.foodId,
                            );

                            if ((_model.markAsAllergySuccessful?.succeeded ??
                                true)) {
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Marked as Allergy!'),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(alertDialogContext),
                                        child: Text('Ok'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            } else {
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Alert'),
                                    content: Text(
                                        'Has error in API for marking this food as allergy'),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(alertDialogContext),
                                        child: Text('Ok'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }

                            safeSetState(() {});
                          },
                          menuIconAction: () async {
                            _model.addToBasketAPIResult = await FoodListNewGroup
                                .pOSTAddFoodToShoppingBasketCall
                                .call(
                              foodId: widget.foodId?.toString(),
                            );

                            if ((_model.addToBasketAPIResult?.succeeded ??
                                true)) {
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Alert'),
                                    content: Text(
                                        'Successfully added to the food basket list.'),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(alertDialogContext),
                                        child: Text('Ok'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            } else {
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Alert'),
                                    content: Text(
                                        'There is an error when calling this add to basket API'),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(alertDialogContext),
                                        child: Text('Ok'),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }

                            safeSetState(() {});
                          },
                          recipeIconAction: () async {
                            await widget.foodRecipeListRedirectionAction
                                ?.call();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (_model.selectedTab == 'about')
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).bGCardSubcard1,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                        border: Border.all(
                          color: FlutterFlowTheme.of(context).strokeCardPrimary,
                        ),
                      ),
                      child: ListView(
                        padding: EdgeInsets.fromLTRB(
                          0,
                          0,
                          0,
                          16.0,
                        ),
                        scrollDirection: Axis.vertical,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 10.0, 16.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child:
                                      whitelableapp_components_library_zjscap_util
                                          .wrapWithModel(
                                    model: _model.subcardFoodMacrosModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child:
                                        whitelableapp_components_library_zjscap
                                            .SubcardFoodMacrosWidget(
                                      calories: _model.calories!,
                                      glycemic: FoodGuideGroup.getSingleFoodCall
                                          .glycemicIndex(
                                        containerGetSingleFoodResponse.jsonBody,
                                      )!,
                                      averagePortion:
                                          '${FoodGuideGroup.getSingleFoodCall.portion(
                                        containerGetSingleFoodResponse.jsonBody,
                                      )}${(String? portionUnit) {
                                        return portionUnit == "n/a"
                                            ? ""
                                            : portionUnit;
                                      }(FoodGuideGroup.getSingleFoodCall.portionUnit(
                                        containerGetSingleFoodResponse.jsonBody,
                                      ))}',
                                      bottomLeftRadius: 0.0,
                                      bottomRightRadius: 0.0,
                                      topLeftRadius: 0.0,
                                      topRightRadius: 0.0,
                                      containerHeight: 76.0,
                                      labelFontSizeCalories: 24.0,
                                      labelFontSizeGlycemic: 24.0,
                                      labelFontSizeAvgPortion: 24.0,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context)
                                      .bGFrameGradientTop,
                                  FlutterFlowTheme.of(context)
                                      .bGFrameGradientBottom
                                ],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16.0),
                                topRight: Radius.circular(16.0),
                              ),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context)
                                    .strokeCardPrimary,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 16.0, 16.0, 16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 8.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'About this food',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                fontSize: 20.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    valueOrDefault<String>(
                                      FoodGuideGroup.getSingleFoodCall
                                          .foodDescription(
                                        containerGetSingleFoodResponse.jsonBody,
                                      ),
                                      'Description',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          fontSize: 16.0,
                                          letterSpacing: 0.0,
                                          lineHeight: 1.5,
                                        ),
                                  ),
                                ].divide(SizedBox(height: 12.0)),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(height: 16.0)),
                      ),
                    ),
                  ),
                ),
              if (_model.selectedTab == 'shopping_tips')
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            FlutterFlowTheme.of(context).bgGradientframeTop100,
                            FlutterFlowTheme.of(context)
                                .bgGradientframeBottom100
                          ],
                          stops: [0.0, 1.0],
                          begin: AlignmentDirectional(0.0, -1.0),
                          end: AlignmentDirectional(0, 1.0),
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                        border: Border.all(
                          color: FlutterFlowTheme.of(context).strokeCardPrimary,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: ListView(
                          padding: EdgeInsets.fromLTRB(
                            0,
                            0,
                            0,
                            16.0,
                          ),
                          scrollDirection: Axis.vertical,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  8.0, 5.0, 8.0, 16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 8.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Shopping Tips',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                fontSize: 20.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                    model: _model.ratingListItemModel1,
                                    updateCallback: () => safeSetState(() {}),
                                    child:
                                        whitelableapp_components_library_zjscap
                                            .RatingListItemWidget(
                                      ratingValue: 5.0,
                                      itemCount: 5,
                                      activeColor: FlutterFlowTheme.of(context)
                                          .buttonPrimaryDefault,
                                      inactiveColor:
                                          FlutterFlowTheme.of(context)
                                              .buttonSecondaryDefault,
                                      iconSize: 16.0,
                                      ratingTextValue: FoodGuideGroup
                                          .getSingleFoodCall
                                          .grading5(
                                        containerGetSingleFoodResponse.jsonBody,
                                      )!,
                                      fontSize: 14.0,
                                      showDivider: true,
                                    ),
                                  ),
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                    model: _model.ratingListItemModel2,
                                    updateCallback: () => safeSetState(() {}),
                                    child:
                                        whitelableapp_components_library_zjscap
                                            .RatingListItemWidget(
                                      ratingValue: 4.0,
                                      itemCount: 5,
                                      activeColor: FlutterFlowTheme.of(context)
                                          .buttonPrimaryDefault,
                                      inactiveColor:
                                          FlutterFlowTheme.of(context)
                                              .buttonSecondaryDefault,
                                      iconSize: 16.0,
                                      ratingTextValue: FoodGuideGroup
                                          .getSingleFoodCall
                                          .grading4(
                                        containerGetSingleFoodResponse.jsonBody,
                                      )!,
                                      fontSize: 14.0,
                                      showDivider: true,
                                    ),
                                  ),
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                    model: _model.ratingListItemModel3,
                                    updateCallback: () => safeSetState(() {}),
                                    child:
                                        whitelableapp_components_library_zjscap
                                            .RatingListItemWidget(
                                      ratingValue: 3.0,
                                      itemCount: 5,
                                      activeColor: FlutterFlowTheme.of(context)
                                          .buttonPrimaryDefault,
                                      inactiveColor:
                                          FlutterFlowTheme.of(context)
                                              .buttonSecondaryDefault,
                                      iconSize: 16.0,
                                      ratingTextValue: FoodGuideGroup
                                          .getSingleFoodCall
                                          .grading3(
                                        containerGetSingleFoodResponse.jsonBody,
                                      )!,
                                      fontSize: 14.0,
                                      showDivider: true,
                                    ),
                                  ),
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                    model: _model.ratingListItemModel4,
                                    updateCallback: () => safeSetState(() {}),
                                    child:
                                        whitelableapp_components_library_zjscap
                                            .RatingListItemWidget(
                                      ratingValue: 2.0,
                                      itemCount: 5,
                                      activeColor: FlutterFlowTheme.of(context)
                                          .buttonPrimaryDefault,
                                      inactiveColor:
                                          FlutterFlowTheme.of(context)
                                              .buttonSecondaryDefault,
                                      iconSize: 16.0,
                                      ratingTextValue: FoodGuideGroup
                                          .getSingleFoodCall
                                          .grading2(
                                        containerGetSingleFoodResponse.jsonBody,
                                      )!,
                                      fontSize: 14.0,
                                      showDivider: true,
                                    ),
                                  ),
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                    model: _model.ratingListItemModel5,
                                    updateCallback: () => safeSetState(() {}),
                                    child:
                                        whitelableapp_components_library_zjscap
                                            .RatingListItemWidget(
                                      ratingValue: 1.0,
                                      itemCount: 5,
                                      activeColor: FlutterFlowTheme.of(context)
                                          .buttonPrimaryDefault,
                                      inactiveColor:
                                          FlutterFlowTheme.of(context)
                                              .buttonSecondaryDefault,
                                      iconSize: 16.0,
                                      ratingTextValue: FoodGuideGroup
                                          .getSingleFoodCall
                                          .grading1(
                                        containerGetSingleFoodResponse.jsonBody,
                                      )!,
                                      fontSize: 14.0,
                                      showDivider: true,
                                    ),
                                  ),
                                ].divide(SizedBox(height: 12.0)),
                              ),
                            ),
                            if (getJsonField(
                                  containerGetSingleFoodResponse.jsonBody,
                                  r'''$.user_important_tip''',
                                ) !=
                                null)
                              whitelableapp_components_library_zjscap_util
                                  .wrapWithModel(
                                model: _model.warningTipsDefaultModel,
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .UsefulTipsDefaultWidget(
                                  borderRadius: 18.0,
                                  icon: Icon(
                                    Icons.warning_amber,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 12.0,
                                  ),
                                  label: getJsonField(
                                    containerGetSingleFoodResponse.jsonBody,
                                    r'''$.user_important_text''',
                                  ).toString(),
                                  sublabel: getJsonField(
                                    containerGetSingleFoodResponse.jsonBody,
                                    r'''$.user_important_tip''',
                                  ).toString(),
                                  labelcolor: () {
                                    if (functions.convertToString(getJsonField(
                                          containerGetSingleFoodResponse
                                              .jsonBody,
                                          r'''$.user_important_text''',
                                        ).toString()) ==
                                        'AVOID') {
                                      return FlutterFlowTheme.of(context)
                                          .errorText;
                                    } else if ((functions
                                                .convertToString(getJsonField(
                                              containerGetSingleFoodResponse
                                                  .jsonBody,
                                              r'''$.user_important_text''',
                                            ).toString()) ==
                                            'STRONGLY AVOID') ||
                                        (functions.convertToString(getJsonField(
                                              containerGetSingleFoodResponse
                                                  .jsonBody,
                                              r'''$.user_important_text''',
                                            ).toString()) ==
                                            'ALWAYS AVOID')) {
                                      return FlutterFlowTheme.of(context)
                                          .errorText;
                                    } else if (functions
                                            .convertToString(getJsonField(
                                          containerGetSingleFoodResponse
                                              .jsonBody,
                                          r'''$.user_important_text''',
                                        ).toString()) ==
                                        'SOMETIMES') {
                                      return FlutterFlowTheme.of(context)
                                          .warningText;
                                    } else if (functions
                                            .convertToString(getJsonField(
                                          containerGetSingleFoodResponse
                                              .jsonBody,
                                          r'''$.user_important_text''',
                                        ).toString()) ==
                                        'POOR') {
                                      return FlutterFlowTheme.of(context)
                                          .warningText;
                                    } else {
                                      return FlutterFlowTheme.of(context)
                                          .badgeGreen;
                                    }
                                  }(),
                                  sublabelcolor: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  containerbgcolorleft:
                                      FlutterFlowTheme.of(context)
                                          .bGCardPrimary1,
                                  containerbordercolor:
                                      FlutterFlowTheme.of(context)
                                          .strokePrimary,
                                  innerPadding: 8.0,
                                  innerBorderRadius: 12.0,
                                  hideLabel: false,
                                  iconContainerSize: 28.0,
                                  innerCirclePadding: 2.0,
                                  containerbgcolorright:
                                      FlutterFlowTheme.of(context)
                                          .bGCardPrimary2,
                                  buttonGradientColorLeft:
                                      FlutterFlowTheme.of(context)
                                          .bGPopupGradientTop,
                                  buttonBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokePrimary,
                                  buttonGradientColorRight:
                                      FlutterFlowTheme.of(context)
                                          .bGPopupGradientBottom,
                                  containerBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokePrimary,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              if (_model.selectedTab == 'graph')
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            FlutterFlowTheme.of(context).bgGradientframeTop100,
                            FlutterFlowTheme.of(context)
                                .bgGradientframeBottom100
                          ],
                          stops: [0.0, 1.0],
                          begin: AlignmentDirectional(0.0, -1.0),
                          end: AlignmentDirectional(0, 1.0),
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                        border: Border.all(
                          color: FlutterFlowTheme.of(context).strokeCardPrimary,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 8.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Nutritional Content',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            fontSize: 20.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(),
                                child:
                                    whitelableapp_components_library_zjscap_util
                                        .wrapWithModel(
                                  model: _model.nutritionBreakdownListModel1,
                                  updateCallback: () => safeSetState(() {}),
                                  child: whitelableapp_components_library_zjscap
                                      .NutritionBreakdownListWidget(
                                    nutrientCategory: 'Carbohydrates',
                                    nutrientCategoryAmount: getJsonField(
                                      widget.carbsContent,
                                      r'''$.carbs''',
                                    ).toString(),
                                    subcategory: functions.mapToKeyValueList(
                                        widget.carbsContent!),
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(),
                                child:
                                    whitelableapp_components_library_zjscap_util
                                        .wrapWithModel(
                                  model: _model.nutritionBreakdownListModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: whitelableapp_components_library_zjscap
                                      .NutritionBreakdownListWidget(
                                    nutrientCategory: 'Fat',
                                    nutrientCategoryAmount: getJsonField(
                                      widget.fatContent,
                                      r'''$.fat_total''',
                                    ).toString(),
                                    subcategory: functions
                                        .mapToKeyValueList(widget.fatContent!),
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(),
                                child:
                                    whitelableapp_components_library_zjscap_util
                                        .wrapWithModel(
                                  model: _model.nutritionBreakdownListModel3,
                                  updateCallback: () => safeSetState(() {}),
                                  child: whitelableapp_components_library_zjscap
                                      .NutritionBreakdownListWidget(
                                    nutrientCategory: 'Proteins',
                                    nutrientCategoryAmount: getJsonField(
                                      widget.proteinContent,
                                      r'''$.protein''',
                                    ).toString(),
                                    subcategory: functions.mapToKeyValueList(
                                        widget.proteinContent!),
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(),
                                child:
                                    whitelableapp_components_library_zjscap_util
                                        .wrapWithModel(
                                  model: _model.nutritionBreakdownListModel4,
                                  updateCallback: () => safeSetState(() {}),
                                  child: whitelableapp_components_library_zjscap
                                      .NutritionBreakdownListWidget(
                                    nutrientCategory: 'Vitamins',
                                    nutrientCategoryAmount: '',
                                    subcategory: functions.mapToKeyValueList(
                                        widget.vitaminsContent!),
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(),
                                child:
                                    whitelableapp_components_library_zjscap_util
                                        .wrapWithModel(
                                  model: _model.nutritionBreakdownListModel5,
                                  updateCallback: () => safeSetState(() {}),
                                  child: whitelableapp_components_library_zjscap
                                      .NutritionBreakdownListWidget(
                                    nutrientCategory: 'Mineral',
                                    nutrientCategoryAmount: '',
                                    subcategory: functions.mapToKeyValueList(
                                        _model.mineralContent!),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

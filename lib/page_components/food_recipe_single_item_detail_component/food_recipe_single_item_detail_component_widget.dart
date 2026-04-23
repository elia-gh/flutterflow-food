import '/backend/api_requests/api_calls.dart';
import '/components/a_i_header/a_i_header_widget.dart';
import '/components/macro_stats_card/macro_stats_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:whitelableapp_components_library_zjscap/app_state.dart'
    as whitelableapp_components_library_zjscap_app_state;
import 'package:whitelableapp_components_library_zjscap/cards/food_text_card/food_text_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/instruction_card/instruction_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/large_food_single_card/large_food_single_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/small_food_card/small_food_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/custom_code/widgets/index.dart'
    as whitelableapp_components_library_zjscap_custom_widgets;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/graphs/star_rating/star_rating_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_food_macros_no_bg/subcard_food_macros_no_bg_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'food_recipe_single_item_detail_component_model.dart';
export 'food_recipe_single_item_detail_component_model.dart';

class FoodRecipeSingleItemDetailComponentWidget extends StatefulWidget {
  const FoodRecipeSingleItemDetailComponentWidget({
    super.key,
    required this.recipeId,
    this.header,
  });

  final int? recipeId;
  final Widget Function()? header;

  @override
  State<FoodRecipeSingleItemDetailComponentWidget> createState() =>
      _FoodRecipeSingleItemDetailComponentWidgetState();
}

class _FoodRecipeSingleItemDetailComponentWidgetState
    extends State<FoodRecipeSingleItemDetailComponentWidget> {
  late FoodRecipeSingleItemDetailComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => FoodRecipeSingleItemDetailComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.getsinglereciperesult =
          await RecipesGroup.getSingleRecipeCall.call(
        id: widget.recipeId,
      );

      if ((_model.getsinglereciperesult?.succeeded ?? true)) {
        _model.isLocalFavorite = (int? value) {
          return value == 1 || value?.toString().trim().toLowerCase() == '1';
        }(getJsonField(
          (_model.getsinglereciperesult?.jsonBody ?? ''),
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
    context.watch<FFAppState>();
    context
        .watch<whitelableapp_components_library_zjscap_app_state.FFAppState>();

    return FutureBuilder<ApiCallResponse>(
      future: RecipesGroup.getSingleRecipeCall.call(
        id: widget.recipeId,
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
        final mainContainerGetSingleRecipeResponse = snapshot.data!;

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
                    if (false)
                      Expanded(
                        child: wrapWithModel(
                          model: _model.aIHeaderModel,
                          updateCallback: () => safeSetState(() {}),
                          child: AIHeaderWidget(
                            title: 'Precision Nutrition AI',
                            noBack: false,
                            desc:
                                'This is an aexcellent choice! You can eat often, everyday.',
                            onBack: () async {},
                          ),
                        ),
                      ),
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
                      child: Builder(
                        builder: (context) =>
                            whitelableapp_components_library_zjscap_util
                                .wrapWithModel(
                          model: _model.largeFoodSingleCardModel,
                          updateCallback: () => safeSetState(() {}),
                          child: whitelableapp_components_library_zjscap
                              .LargeFoodSingleCardWidget(
                            itemName: getJsonField(
                              mainContainerGetSingleRecipeResponse.jsonBody,
                              r'''$.title''',
                            ).toString(),
                            duration: getJsonField(
                              mainContainerGetSingleRecipeResponse.jsonBody,
                              r'''$.cook_time''',
                            ),
                            percentageValue: (getJsonField(
                                      mainContainerGetSingleRecipeResponse
                                          .jsonBody,
                                      r'''$.importance_val''',
                                    ) *
                                    20)
                                .toDouble(),
                            status: getJsonField(
                              mainContainerGetSingleRecipeResponse.jsonBody,
                              r'''$.importance_text''',
                            ).toString(),
                            isFavourite: _model.isLocalFavorite,
                            image: getJsonField(
                              mainContainerGetSingleRecipeResponse.jsonBody,
                              r'''$.images[0]''',
                            ).toString(),
                            rating: '5.0 (100)',
                            ingredientCount: getJsonField(
                              mainContainerGetSingleRecipeResponse.jsonBody,
                              r'''$.ingredient_count''',
                            ).toString(),
                            isButtonsVisible: true,
                            tabList: FFAppState().recipeTabList,
                            onFavouriteTapAction: () async {
                              if (_model.isLocalFavorite == true) {
                                _model.removesavefavoriterecipe =
                                    await RecipesGroup
                                        .removeFavouriteRecipeForAUserCall
                                        .call(
                                  id: widget.recipeId,
                                );

                                _model.isLocalFavorite = false;
                                safeSetState(() {});
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Alert'),
                                      content: Text(
                                          'Successfully removed this recipe from favorites'),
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
                                _model.savefavoriterecipe = await RecipesGroup
                                    .setFavoriteRecipeForUserCall
                                    .call(
                                  id: widget.recipeId,
                                );

                                _model.isLocalFavorite = true;
                                safeSetState(() {});
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Alert'),
                                      content: Text(
                                          'Successfully added this recipe to favorites'),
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
                            firstButtonIconAction: () async {
                              _model.selectedTab = 'ingredients';
                              safeSetState(() {});
                            },
                            secondButtonIconAction: () async {
                              _model.selectedTab = 'instructions';
                              safeSetState(() {});
                            },
                            thirdButtonAction: () async {
                              _model.selectedTab = 'nutrition_facts';
                              safeSetState(() {});
                            },
                            fourthButtonAction: () async {
                              _model.selectedTab = 'taste_profile';
                              safeSetState(() {});
                            },
                            fifthButtonAction: () async {
                              _model.selectedTab = 'reviews';
                              safeSetState(() {});
                            },
                            sixthButtonAction: () async {
                              await Share.share(
                                getJsonField(
                                  mainContainerGetSingleRecipeResponse.jsonBody,
                                  r'''$.title''',
                                ).toString(),
                                sharePositionOrigin:
                                    getWidgetBoundingBox(context),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).bGSubcardPrimary,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 11.9,
                        color: Color(0x08000000),
                        offset: Offset(
                          0.0,
                          4.0,
                        ),
                      )
                    ],
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16.0),
                      topRight: Radius.circular(16.0),
                    ),
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokeCardPrimary,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      if ((_model.selectedTab == 'nutrition_facts') ||
                          (_model.selectedTab == 'ingredients'))
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 20.0, 16.0, 20.0),
                                child:
                                    whitelableapp_components_library_zjscap_util
                                        .wrapWithModel(
                                  model: _model.subcardFoodMacrosNoBgModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: whitelableapp_components_library_zjscap
                                      .SubcardFoodMacrosNoBgWidget(
                                    statValue1: '1',
                                    statValue2: '2',
                                    statValue3: '1',
                                    statValue1FontSize: 20.0,
                                    statValue2FontSize: 20.0,
                                    statValue3labelFontSize: 20.0,
                                    labelText1: 'Ingredients',
                                    labelText2: 'Minutes',
                                    labelText3: 'Avg. Portion',
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      if (_model.selectedTab == 'ingredients')
                        Expanded(
                          child: Container(
                            height: 320.0,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context)
                                      .bgGradientframeTop100,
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
                              padding: EdgeInsets.all(16.0),
                              child: ListView(
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.vertical,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 8.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Ingredients',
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
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 16.0),
                                    child: FutureBuilder<ApiCallResponse>(
                                      future: RecipesGroup
                                          .getIngredientsForASingleRecipeCall
                                          .call(
                                        id: widget.recipeId,
                                      ),
                                      builder: (context, snapshot) {
                                        // Customize what your widget looks like when it's loading.
                                        if (!snapshot.hasData) {
                                          return Center(
                                            child: SizedBox(
                                              width: 50.0,
                                              height: 50.0,
                                              child: CircularProgressIndicator(
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(
                                                  FlutterFlowTheme.of(context)
                                                      .buttonPrimary1,
                                                ),
                                              ),
                                            ),
                                          );
                                        }
                                        final columnGetIngredientsForASingleRecipeResponse =
                                            snapshot.data!;

                                        return Builder(
                                          builder: (context) {
                                            final ingredientRow = RecipesGroup
                                                .getIngredientsForASingleRecipeCall
                                                .ingredientData(
                                                  columnGetIngredientsForASingleRecipeResponse
                                                      .jsonBody,
                                                )
                                                .toList();

                                            return Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: List.generate(
                                                  ingredientRow.length,
                                                  (ingredientRowIndex) {
                                                final ingredientRowItem =
                                                    ingredientRow[
                                                        ingredientRowIndex];
                                                return FutureBuilder<
                                                    ApiCallResponse>(
                                                  future: FoodGuideGroup
                                                      .getSingleFoodCall
                                                      .call(
                                                    id: valueOrDefault<String>(
                                                      getJsonField(
                                                        ingredientRowItem,
                                                        r'''$.food_id''',
                                                      )?.toString(),
                                                      '1',
                                                    ),
                                                  ),
                                                  builder: (context, snapshot) {
                                                    // Customize what your widget looks like when it's loading.
                                                    if (!snapshot.hasData) {
                                                      return Center(
                                                        child: SizedBox(
                                                          width: 50.0,
                                                          height: 50.0,
                                                          child:
                                                              CircularProgressIndicator(
                                                            valueColor:
                                                                AlwaysStoppedAnimation<
                                                                    Color>(
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .buttonPrimary1,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                    final smallFoodCardGetSingleFoodResponse =
                                                        snapshot.data!;

                                                    return whitelableapp_components_library_zjscap
                                                        .SmallFoodCardWidget(
                                                      key: Key(
                                                          'Key698_${ingredientRowIndex}_of_${ingredientRow.length}'),
                                                      cardLabel: valueOrDefault<
                                                          String>(
                                                        '${valueOrDefault<String>(
                                                          getJsonField(
                                                            ingredientRowItem,
                                                            r'''$.amount''',
                                                          )?.toString(),
                                                          '0',
                                                        )} ${valueOrDefault<String>(
                                                          getJsonField(
                                                            ingredientRowItem,
                                                            r'''$.unit''',
                                                          )?.toString(),
                                                          'mg',
                                                        )} ${valueOrDefault<String>(
                                                          getJsonField(
                                                            ingredientRowItem,
                                                            r'''$.food_name''',
                                                          )?.toString(),
                                                          'Unknown food',
                                                        )}',
                                                        'Unknown Food',
                                                      ),
                                                      cardImage: getJsonField(
                                                        smallFoodCardGetSingleFoodResponse
                                                            .jsonBody,
                                                        r'''$.image''',
                                                      ).toString(),
                                                      percentageValue:
                                                          getJsonField(
                                                                smallFoodCardGetSingleFoodResponse
                                                                    .jsonBody,
                                                                r'''$.user_importance_val''',
                                                              ) *
                                                              20,
                                                      description: getJsonField(
                                                        smallFoodCardGetSingleFoodResponse
                                                            .jsonBody,
                                                        r'''$.description''',
                                                      ).toString(),
                                                      onCardTapAction:
                                                          () async {},
                                                    );
                                                  },
                                                );
                                              }).divide(SizedBox(height: 10.0)),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      if (_model.selectedTab == 'instructions')
                        Expanded(
                          child: Container(
                            height: 100.0,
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
                              padding: EdgeInsets.all(16.0),
                              child: ListView(
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.vertical,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 5.0, 0.0, 0.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 8.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Instructions',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          fontSize: 20.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Builder(
                                    builder: (context) {
                                      final foodRecipeRow =
                                          RecipesGroup.getSingleRecipeCall
                                                  .instructionsM(
                                                    mainContainerGetSingleRecipeResponse
                                                        .jsonBody,
                                                  )
                                                  ?.toList() ??
                                              [];

                                      return Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children:
                                            List.generate(foodRecipeRow.length,
                                                (foodRecipeRowIndex) {
                                          final foodRecipeRowItem =
                                              foodRecipeRow[foodRecipeRowIndex];
                                          return Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 10.0, 0.0, 0.0),
                                                  child:
                                                      whitelableapp_components_library_zjscap
                                                          .InstructionCardWidget(
                                                    key: Key(
                                                        'Keyyos_${foodRecipeRowIndex}_of_${foodRecipeRow.length}'),
                                                    cardLabel:
                                                        foodRecipeRowItem,
                                                    number:
                                                        (valueOrDefault<int>(
                                                                  foodRecipeRowIndex,
                                                                  1,
                                                                ) +
                                                                1)
                                                            .toDouble(),
                                                    numberFontSize: 32.0,
                                                    descriptionFontSize: 16.0,
                                                    descriptionColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .textPrimary,
                                                    numberColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .textPrimary,
                                                    showDivider: false,
                                                    onCardTapAction:
                                                        () async {},
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                      );
                                    },
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Expanded(
                                        child:
                                            whitelableapp_components_library_zjscap_util
                                                .wrapWithModel(
                                          model: _model.foodTextCardModel,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child:
                                              whitelableapp_components_library_zjscap
                                                  .FoodTextCardWidget(
                                            borderRadius: 18.0,
                                            label: 'NOTE(S)',
                                            sublabel:
                                                'Have fun trying different nuts and dry fruit to change the flavour :)',
                                            labelcolor:
                                                FlutterFlowTheme.of(context)
                                                    .textPrimary,
                                            sublabelcolor:
                                                FlutterFlowTheme.of(context)
                                                    .secondaryText,
                                            containerbgcolorleft:
                                                FlutterFlowTheme.of(context)
                                                    .bGCardPrimary1,
                                            innerPadding: 8.0,
                                            innerBorderRadius: 12.0,
                                            hideLabel: false,
                                            containerbgcolorright:
                                                FlutterFlowTheme.of(context)
                                                    .bGCardPrimary2,
                                            containerBorderColor:
                                                FlutterFlowTheme.of(context)
                                                    .strokePrimary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      if (_model.selectedTab == 'nutrition_facts')
                        Expanded(
                          child: Container(
                            height: 100.0,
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
                                    .strokeButtonSecondary,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: ListView(
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.vertical,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 5.0, 0.0, 0.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 8.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 10.0),
                                                child: Text(
                                                  'Nutritional Properties',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        fontSize: 20.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16.0),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.5,
                                          height: 200.0,
                                          child: custom_widgets
                                              .CustomCircularGraph(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.5,
                                            height: 200.0,
                                            totalKcals: 1469,
                                            proteinG: 5,
                                            carbsG: 40,
                                            fatsG: 21,
                                            isCaloriesVisible: true,
                                          ),
                                        ),
                                        Expanded(
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    10.0, 0.0, 10.0, 0.0),
                                            child: Container(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.4,
                                              height: 200.0,
                                              decoration: BoxDecoration(),
                                              child: wrapWithModel(
                                                model:
                                                    _model.macroStatsCardModel,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: MacroStatsCardWidget(),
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
                          ),
                        ),
                      if (_model.selectedTab == 'taste_profile')
                        Expanded(
                          child: Container(
                            height: 100.0,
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
                                    .strokeButtonSecondary,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: ListView(
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.vertical,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 5.0, 0.0, 0.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 8.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Taste Profile',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          fontSize: 20.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 20.0, 0.0, 0.0),
                                          child: Container(
                                            width: 400.0,
                                            height: 150.0,
                                            child:
                                                whitelableapp_components_library_zjscap_custom_widgets
                                                    .CustomFoodTasteGraph(
                                              width: 400.0,
                                              height: 150.0,
                                              data: functions
                                                  .computeTastePercentage(
                                                      valueOrDefault<int>(
                                                        RecipesGroup
                                                            .getSingleRecipeCall
                                                            .salty(
                                                          mainContainerGetSingleRecipeResponse
                                                              .jsonBody,
                                                        ),
                                                        1,
                                                      ),
                                                      valueOrDefault<int>(
                                                        RecipesGroup
                                                            .getSingleRecipeCall
                                                            .savoury(
                                                          mainContainerGetSingleRecipeResponse
                                                              .jsonBody,
                                                        ),
                                                        1,
                                                      ),
                                                      valueOrDefault<int>(
                                                        RecipesGroup
                                                            .getSingleRecipeCall
                                                            .bitter(
                                                          mainContainerGetSingleRecipeResponse
                                                              .jsonBody,
                                                        ),
                                                        1,
                                                      ),
                                                      valueOrDefault<int>(
                                                        RecipesGroup
                                                            .getSingleRecipeCall
                                                            .sour(
                                                          mainContainerGetSingleRecipeResponse
                                                              .jsonBody,
                                                        ),
                                                        1,
                                                      ),
                                                      valueOrDefault<int>(
                                                        RecipesGroup
                                                            .getSingleRecipeCall
                                                            .spicy(
                                                          mainContainerGetSingleRecipeResponse
                                                              .jsonBody,
                                                        ),
                                                        1,
                                                      ),
                                                      valueOrDefault<int>(
                                                        RecipesGroup
                                                            .getSingleRecipeCall
                                                            .sweet(
                                                          mainContainerGetSingleRecipeResponse
                                                              .jsonBody,
                                                        ),
                                                        1,
                                                      )),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      if (_model.selectedTab == 'reviews')
                        Expanded(
                          child: Container(
                            height: 100.0,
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
                                    .strokeButtonSecondary,
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 16.0, 16.0, 8.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Reviews',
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
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 10.0, 16.0, 20.0),
                                    child: Builder(
                                      builder: (context) {
                                        final reviewsRow = FFAppState()
                                            .reviewsSampleData
                                            .toList();

                                        return SingleChildScrollView(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children:
                                                List.generate(reviewsRow.length,
                                                    (reviewsRowIndex) {
                                              final reviewsRowItem =
                                                  reviewsRow[reviewsRowIndex];
                                              return Container(
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        1.0,
                                                height: 400.0,
                                                decoration: BoxDecoration(
                                                  boxShadow: [
                                                    BoxShadow(
                                                      blurRadius: 4.0,
                                                      color: Color(0x0000000D),
                                                      offset: Offset(
                                                        4.0,
                                                        4.0,
                                                      ),
                                                    )
                                                  ],
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground
                                                    ],
                                                    stops: [0.0, 1.0],
                                                    begin: AlignmentDirectional(
                                                        0.0, -1.0),
                                                    end: AlignmentDirectional(
                                                        0, 1.0),
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(16.0),
                                                    topRight:
                                                        Radius.circular(16.0),
                                                    bottomLeft:
                                                        Radius.circular(16.0),
                                                    bottomRight:
                                                        Radius.circular(16.0),
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(13.0, 13.0,
                                                          13.0, 13.0),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        24.0),
                                                            child:
                                                                Image.network(
                                                              getJsonField(
                                                                reviewsRowItem,
                                                                r'''$.avatar''',
                                                              ).toString(),
                                                              width: 40.0,
                                                              height: 40.0,
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        10.0,
                                                                        0.0,
                                                                        0.0,
                                                                        0.0),
                                                            child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                  getJsonField(
                                                                    reviewsRowItem,
                                                                    r'''$.name''',
                                                                  ).toString(),
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'SF Pro Display',
                                                                        fontSize:
                                                                            16.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.normal,
                                                                      ),
                                                                ),
                                                                Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          5.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    getJsonField(
                                                                      reviewsRowItem,
                                                                      r'''$.date''',
                                                                    ).toString(),
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          color:
                                                                              Color(0xFF607495),
                                                                          fontSize:
                                                                              12.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    10.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            whitelableapp_components_library_zjscap
                                                                .StarRatingWidget(
                                                              key: Key(
                                                                  'Keykd6_${reviewsRowIndex}_of_${reviewsRow.length}'),
                                                              itemsCount: 5,
                                                              iconSize: 20.0,
                                                              activeColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .buttonPrimary1,
                                                              inactiveColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                              initialRating:
                                                                  getJsonField(
                                                                reviewsRowItem,
                                                                r'''$.ratings''',
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    10.0),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Expanded(
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        -1.0,
                                                                        0.0),
                                                                child: Padding(
                                                                  padding: EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          10.0,
                                                                          0.0,
                                                                          0.0),
                                                                  child: Text(
                                                                    getJsonField(
                                                                      reviewsRowItem,
                                                                      r'''$.description''',
                                                                    ).toString(),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                          fontSize:
                                                                              14.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      0.0,
                                                                      10.0),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Expanded(
                                                                child:
                                                                    ClipRRect(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  child: Image
                                                                      .network(
                                                                    getJsonField(
                                                                      reviewsRowItem,
                                                                      r'''$.photo_review''',
                                                                    ).toString(),
                                                                    height:
                                                                        170.0,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            }).divide(SizedBox(height: 15.0)),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ].divide(SizedBox(height: 24.0)),
          ),
        );
      },
    );
  }
}

import '/backend/api_requests/api_calls.dart';
import '/components/a_i_header/a_i_header_widget.dart';
import '/components/macro_stats_card/macro_stats_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:whitelableapp_components_library_zjscap/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart'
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
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_food_macros_no_bg/subcard_food_macros_no_bg_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'food_diary_add_recipe_component_model.dart';
export 'food_diary_add_recipe_component_model.dart';

class FoodDiaryAddRecipeComponentWidget extends StatefulWidget {
  const FoodDiaryAddRecipeComponentWidget({
    super.key,
    int? foodId,
    this.calories,
    this.image,
    this.foodTitle,
    this.ingredients,
    this.minutes,
    this.servings,
    this.header,
  }) : this.foodId = foodId ?? 937;

  final int foodId;
  final String? calories;
  final String? image;
  final String? foodTitle;
  final String? ingredients;
  final String? minutes;
  final String? servings;
  final Widget Function()? header;

  @override
  State<FoodDiaryAddRecipeComponentWidget> createState() =>
      _FoodDiaryAddRecipeComponentWidgetState();
}

class _FoodDiaryAddRecipeComponentWidgetState
    extends State<FoodDiaryAddRecipeComponentWidget> {
  late FoodDiaryAddRecipeComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDiaryAddRecipeComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.foodId = widget.foodId;
      _model.calories = widget.calories;
      _model.image = widget.image;
      _model.foodTitle = widget.foodTitle;
      _model.ingredients = widget.ingredients;
      _model.minutes = widget.minutes;
      _model.servings = widget.servings;
      safeSetState(() {});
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
      future: RecipesGroup.getSingleRecipeCall.call(
        id: widget.foodId,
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
        final containerGetSingleRecipeResponse = snapshot.data!;

        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FlutterFlowTheme.of(context).bGGradientTop,
                FlutterFlowTheme.of(context).bGGradientBottom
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
                  mainAxisAlignment: MainAxisAlignment.center,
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
              if (false)
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      whitelableapp_components_library_zjscap_util
                          .wrapWithModel(
                        model: _model.secondaryButtonRoundModel1,
                        updateCallback: () => safeSetState(() {}),
                        child: whitelableapp_components_library_zjscap
                            .SecondaryButtonRoundWidget(
                          buttonWidth: 50.0,
                          buttonHeight: 50.0,
                          isDisabled: false,
                          buttonBorderColor: Color(0xFFDAE5ED),
                          icon: Icon(
                            Icons.arrow_back_ios_rounded,
                            color: Color(0xFF455163),
                            size: 16.0,
                          ),
                          onTap: () async {
                            context.safePop();
                          },
                        ),
                      ),
                      Expanded(
                        child: wrapWithModel(
                          model: _model.aIHeaderModel,
                          updateCallback: () => safeSetState(() {}),
                          child: AIHeaderWidget(
                            title: 'Precision Nutrition AI',
                            noBack: false,
                            desc: 'Add this food',
                            onBack: () async {},
                          ),
                        ),
                      ),
                      whitelableapp_components_library_zjscap_util
                          .wrapWithModel(
                        model: _model.secondaryButtonRoundModel2,
                        updateCallback: () => safeSetState(() {}),
                        child: whitelableapp_components_library_zjscap
                            .SecondaryButtonRoundWidget(
                          buttonWidth: 50.0,
                          buttonHeight: 50.0,
                          isDisabled: false,
                          buttonBorderColor: Color(0xFFDAE5ED),
                          icon: Icon(
                            Icons.add,
                            color: Color(0xFF455163),
                            size: 16.0,
                          ),
                          onTap: () async {
                            context.pushNamed(FoodDiaryWidget.routeName);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
                        child: whitelableapp_components_library_zjscap_util
                            .wrapWithModel(
                          model: _model.largeFoodSingleCardModel,
                          updateCallback: () => safeSetState(() {}),
                          child: whitelableapp_components_library_zjscap
                              .LargeFoodSingleCardWidget(
                            itemName: getJsonField(
                              containerGetSingleRecipeResponse.jsonBody,
                              r'''$.title''',
                            ).toString(),
                            duration: getJsonField(
                              containerGetSingleRecipeResponse.jsonBody,
                              r'''$.cook_time''',
                            ),
                            percentageValue: (getJsonField(
                                      containerGetSingleRecipeResponse.jsonBody,
                                      r'''$.importance_val''',
                                    ) *
                                    20)
                                .toDouble(),
                            status: getJsonField(
                              containerGetSingleRecipeResponse.jsonBody,
                              r'''$.importance_text''',
                            ).toString(),
                            videoUrl: '',
                            isFavourite: false,
                            image: getJsonField(
                              containerGetSingleRecipeResponse.jsonBody,
                              r'''$.images[0]''',
                            ).toString(),
                            rating: '4.3 (78)',
                            ingredientCount: '11',
                            isButtonsVisible: false,
                            onFavouriteTapAction: () async {},
                            firstButtonIconAction: () async {},
                            secondButtonIconAction: () async {},
                            thirdButtonAction: () async {},
                            fourthButtonAction: () async {},
                            fifthButtonAction: () async {},
                            sixthButtonAction: () async {},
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
                    color: FlutterFlowTheme.of(context).bGCardSubcard1,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 11.9,
                        color: Color(0x08000000),
                        offset: Offset(
                          0.0,
                          4.0,
                        ),
                        spreadRadius: 0.0,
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
                                  statValue3: '1 Tbspn',
                                  statValue1FontSize: 20.0,
                                  statValue2FontSize: 20.0,
                                  statValue3labelFontSize: 20.0,
                                  labelText1: 'Ingredients',
                                  labelText2: 'Minutes',
                                  labelText3: 'Portion',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        height: MediaQuery.sizeOf(context).height * 0.45,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 11.9,
                              color: Color(0x08000000),
                              offset: Offset(
                                0.0,
                                4.0,
                              ),
                              spreadRadius: 0.0,
                            )
                          ],
                          gradient: LinearGradient(
                            colors: [
                              FlutterFlowTheme.of(context)
                                  .bgGradientframeTop100,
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
                            color:
                                FlutterFlowTheme.of(context).strokeCardPrimary,
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 16.0, 0.0, 0.0),
                                child: Container(
                                  height: 250.0,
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
                                        spreadRadius: 0.0,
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
                                      begin: AlignmentDirectional(-1.0, 0.0),
                                      end: AlignmentDirectional(1.0, 0),
                                    ),
                                    borderRadius: BorderRadius.circular(12.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .strokeCardPrimary,
                                      width: 2.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.45,
                                          height: 200.0,
                                          child:
                                              whitelableapp_components_library_zjscap_custom_widgets
                                                  .CustomCircularGraph(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.45,
                                            height: 200.0,
                                            totalKcals: 1469,
                                            proteinG: 5,
                                            carbsG: 45,
                                            fatsG: 21,
                                            isCaloriesVisible: false,
                                          ),
                                        ),
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.3,
                                          height: 200.0,
                                          decoration: BoxDecoration(),
                                          child: wrapWithModel(
                                            model: _model.macroStatsCardModel,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: MacroStatsCardWidget(),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 16.0, 24.0, 16.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Ingredients',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            color: FlutterFlowTheme.of(context)
                                                .textPrimary,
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
                                    24.0, 0.0, 24.0, 0.0),
                                child: Container(
                                  width: double.infinity,
                                  height: 270.0,
                                  decoration: BoxDecoration(),
                                  child: FutureBuilder<ApiCallResponse>(
                                    future: RecipesGroup
                                        .getIngredientsForASingleRecipeCall
                                        .call(
                                      id: widget.foodId,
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
                                                  AlwaysStoppedAnimation<Color>(
                                                FlutterFlowTheme.of(context)
                                                    .buttonPrimary1,
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      final ingredientListGetIngredientsForASingleRecipeResponse =
                                          snapshot.data!;

                                      return Builder(
                                        builder: (context) {
                                          final ingredientRow = RecipesGroup
                                              .getIngredientsForASingleRecipeCall
                                              .ingredientData(
                                                ingredientListGetIngredientsForASingleRecipeResponse
                                                    .jsonBody,
                                              )
                                              .toList();

                                          return SingleChildScrollView(
                                            primary: false,
                                            child: Column(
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
                                                    id: getJsonField(
                                                      ingredientRowItem,
                                                      r'''$.food_id''',
                                                    ).toString(),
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
                                                          'Keyv5v_${ingredientRowIndex}_of_${ingredientRow.length}'),
                                                      cardLabel:
                                                          '${getJsonField(
                                                        ingredientRowItem,
                                                        r'''$.amount''',
                                                      ).toString()} ${getJsonField(
                                                        ingredientRowItem,
                                                        r'''$.unit''',
                                                      ).toString()} ${getJsonField(
                                                        ingredientRowItem,
                                                        r'''$.food_name''',
                                                      ).toString()}',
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
                                                      showIcon: true,
                                                      containerBG:
                                                          Colors.transparent,
                                                      showDivider: true,
                                                      containerHeight: 65.0,
                                                      containerBG2:
                                                          Colors.transparent,
                                                      onCardTapAction:
                                                          () async {},
                                                    );
                                                  },
                                                );
                                              }),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 0.0, 24.0, 8.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Instructions',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            color: FlutterFlowTheme.of(context)
                                                .textPrimary,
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
                                    24.0, 0.0, 24.0, 0.0),
                                child: Container(
                                  height: 300.0,
                                  decoration: BoxDecoration(),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 0.0, 12.0, 40.0),
                                    child: Builder(
                                      builder: (context) {
                                        final ins =
                                            RecipesGroup.getSingleRecipeCall
                                                    .instructionsM(
                                                      containerGetSingleRecipeResponse
                                                          .jsonBody,
                                                    )
                                                    ?.toList() ??
                                                [];

                                        return SingleChildScrollView(
                                          primary: false,
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: List.generate(ins.length,
                                                (insIndex) {
                                              final insItem = ins[insIndex];
                                              return Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  10.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: whitelableapp_components_library_zjscap
                                                          .InstructionCardWidget(
                                                        key: Key(
                                                            'Keyjh7_${insIndex}_of_${ins.length}'),
                                                        cardLabel: insItem,
                                                        number: (valueOrDefault<
                                                                    int>(
                                                                  insIndex,
                                                                  1,
                                                                ) +
                                                                1)
                                                            .toDouble(),
                                                        numberFontSize: 24.0,
                                                        descriptionFontSize:
                                                            16.0,
                                                        descriptionColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textPrimary,
                                                        numberColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textPrimary,
                                                        onCardTapAction:
                                                            () async {},
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ].divide(SizedBox(height: 8.0)),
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

import '/backend/api_requests/api_calls.dart';
import '/components/macro_stats_card/macro_stats_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:whitelableapp_components_library_zjscap/cards/food_overview_single_card/food_overview_single_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/custom_code/widgets/index.dart'
    as whitelableapp_components_library_zjscap_custom_widgets;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/list_items/nutrition_breakdown_list/nutrition_breakdown_list_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_food_macros_no_bg/subcard_food_macros_no_bg_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'food_diary_select_food_details_component_model.dart';
export 'food_diary_select_food_details_component_model.dart';

class FoodDiarySelectFoodDetailsComponentWidget extends StatefulWidget {
  const FoodDiarySelectFoodDetailsComponentWidget({
    super.key,
    required this.foodId,
    this.calories,
    this.carbsContent,
    this.fatContent,
    this.proteinContent,
    this.vitaminsContent,
    this.mineralContent,
    this.image,
    this.foodTitle,
    this.header,
  });

  final int? foodId;
  final String? calories;
  final dynamic carbsContent;
  final dynamic fatContent;
  final dynamic proteinContent;
  final dynamic vitaminsContent;
  final dynamic mineralContent;
  final String? image;
  final String? foodTitle;
  final Widget Function()? header;

  @override
  State<FoodDiarySelectFoodDetailsComponentWidget> createState() =>
      _FoodDiarySelectFoodDetailsComponentWidgetState();
}

class _FoodDiarySelectFoodDetailsComponentWidgetState
    extends State<FoodDiarySelectFoodDetailsComponentWidget> {
  late FoodDiarySelectFoodDetailsComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => FoodDiarySelectFoodDetailsComponentModel());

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
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 16.0),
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
                          model: _model.foodOverviewSingleCardModel,
                          updateCallback: () => safeSetState(() {}),
                          child: whitelableapp_components_library_zjscap
                              .FoodOverviewSingleCardWidget(
                            title: widget.foodTitle!,
                            image: widget.image!,
                            itemDescription: '',
                            favoriteIconAction: () async {
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('yt'),
                                    content: Text('uyh'),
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
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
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
                            child: whitelableapp_components_library_zjscap_util
                                .wrapWithModel(
                              model: _model.subcardFoodMacrosNoBgModel,
                              updateCallback: () => safeSetState(() {}),
                              child: whitelableapp_components_library_zjscap
                                  .SubcardFoodMacrosNoBgWidget(
                                statValue1: widget.calories!,
                                statValue2: FoodGuideGroup.getSingleFoodCall
                                    .glycemicIndex(
                                  containerGetSingleFoodResponse.jsonBody,
                                )!,
                                statValue3:
                                    '${FoodGuideGroup.getSingleFoodCall.portion(
                                  containerGetSingleFoodResponse.jsonBody,
                                )}${(String? portionUnit) {
                                  return portionUnit == "n/a"
                                      ? ""
                                      : portionUnit;
                                }(FoodGuideGroup.getSingleFoodCall.portionUnit(
                                  containerGetSingleFoodResponse.jsonBody,
                                ))}',
                                statValue1FontSize: 20.0,
                                statValue2FontSize: 20.0,
                                statValue3labelFontSize: 20.0,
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
                            FlutterFlowTheme.of(context).bGFrameGradientTop,
                            FlutterFlowTheme.of(context).bGFrameGradientBottom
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
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  24.0, 16.0, 24.0, 16.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Nutritional Properties',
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
                                    FlutterFlowTheme.of(context).bGCardPrimary1,
                                    FlutterFlowTheme.of(context).bGCardPrimary2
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
                                      width: MediaQuery.sizeOf(context).width *
                                          0.45,
                                      height: 200.0,
                                      child:
                                          whitelableapp_components_library_zjscap_custom_widgets
                                              .CustomCircularGraph(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.45,
                                        height: 200.0,
                                        totalKcals: 1469,
                                        proteinG: 5,
                                        carbsG: 40,
                                        fatsG: 21,
                                      ),
                                    ),
                                    Container(
                                      width: MediaQuery.sizeOf(context).width *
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
                            if (false)
                              Container(
                                decoration: BoxDecoration(),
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
                                  nutrientCategory: 'Fat',
                                  nutrientCategoryAmount: getJsonField(
                                    widget.fatContent,
                                    r'''$.fat_total''',
                                  ).toString(),
                                  subcategory: functions
                                      .mapToKeyValueList(widget.fatContent!),
                                  showDivider: true,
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
                                  nutrientCategory: 'Proteins',
                                  nutrientCategoryAmount: getJsonField(
                                    widget.proteinContent,
                                    r'''$.protein''',
                                  ).toString(),
                                  subcategory: functions.mapToKeyValueList(
                                      widget.proteinContent!),
                                  showDivider: true,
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
                                  nutrientCategory: 'Vitamins',
                                  nutrientCategoryAmount: '',
                                  subcategory: functions.mapToKeyValueList(
                                      widget.vitaminsContent!),
                                  showDivider: true,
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
                                  nutrientCategory: 'Mineral',
                                  nutrientCategoryAmount: '',
                                  subcategory: functions.mapToKeyValueList(
                                      widget.mineralContent!),
                                  showDivider: true,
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
            ].divide(SizedBox(height: 12.0)),
          ),
        );
      },
    );
  }
}

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'package:ff_commons/api_requests/api_paging_params.dart';
import 'package:whitelableapp_components_library_zjscap/cards/food_card/food_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/tabs/tab/tab_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'food_diary_select_food_component_model.dart';
export 'food_diary_select_food_component_model.dart';

class FoodDiarySelectFoodComponentWidget extends StatefulWidget {
  const FoodDiarySelectFoodComponentWidget({
    super.key,
    this.header,
    this.allFoodTabCardAction,
    this.recipesTabCardAction,
    this.savedMealsTabCardAction,
    this.favoritesTabCardAction,
  });

  final Widget Function()? header;
  final Future Function(
      int? foodId,
      String? calories,
      dynamic carbsContent,
      dynamic fatContent,
      dynamic proteinContent,
      dynamic vitaminsContent,
      dynamic mineralContent,
      String? image,
      String? foodTitle)? allFoodTabCardAction;
  final Future Function(
      int? foodId,
      String? calories,
      String? image,
      String? foodTitle,
      String? ingredients,
      String? minutes,
      String? servings)? recipesTabCardAction;
  final Future Function(
      int? foodId,
      String? calories,
      String? image,
      String? foodTitle,
      String? ingredients,
      String? minutes,
      String? servings)? savedMealsTabCardAction;
  final Future Function(
      int? foodId,
      String? calories,
      dynamic carbsContent,
      dynamic fatContent,
      dynamic proteinContent,
      dynamic vitaminsContent,
      dynamic mineralContent,
      String? image,
      String? foodTitle)? favoritesTabCardAction;

  @override
  State<FoodDiarySelectFoodComponentWidget> createState() =>
      _FoodDiarySelectFoodComponentWidgetState();
}

class _FoodDiarySelectFoodComponentWidgetState
    extends State<FoodDiarySelectFoodComponentWidget> {
  late FoodDiarySelectFoodComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDiarySelectFoodComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.selectedTab = 'All Food';
      safeSetState(() {});
      _model.getRecipesList = await RecipesGroup.getRecipeCall.call(
        page: 1,
      );

      _model.recipesData = RecipesGroup.getRecipeCall
          .foodRecipeList(
            (_model.getRecipesList?.jsonBody ?? ''),
          )!
          .toList()
          .cast<dynamic>();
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
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
            child: whitelableapp_components_library_zjscap_util.wrapWithModel(
              model: _model.tabModel,
              updateCallback: () => safeSetState(() {}),
              child: whitelableapp_components_library_zjscap.TabWidget(
                tabList: _model.tabList,
                textColor: FlutterFlowTheme.of(context).primaryText,
                onTap: () async {
                  _model.selectedTab = _model.tabModel.selectedTab!;
                  safeSetState(() {});
                },
              ),
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                if (_model.selectedTab == 'All Food')
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                      ),
                      child: RefreshIndicator(
                        color: FlutterFlowTheme.of(context).buttonPrimary1,
                        onRefresh: () async {
                          safeSetState(() =>
                              _model.listViewPagingController1?.refresh());
                          await _model.waitForOnePageForListView1();
                        },
                        child:
                            PagedListView<ApiPagingParams, dynamic>.separated(
                          pagingController: _model.setListViewController1(
                            (nextPageMarker) =>
                                FoodGuideGroup.getAllFoodCall.call(
                              page: valueOrDefault<String>(
                                nextPageMarker.nextPageNumber.toString(),
                                '1',
                              ),
                            ),
                          ),
                          padding: EdgeInsets.fromLTRB(
                            0,
                            0,
                            0,
                            16.0,
                          ),
                          reverse: false,
                          scrollDirection: Axis.vertical,
                          separatorBuilder: (_, __) => SizedBox(height: 16.0),
                          builderDelegate: PagedChildBuilderDelegate<dynamic>(
                            // Customize what your widget looks like when it's loading the first page.
                            firstPageProgressIndicatorBuilder: (_) => Center(
                              child: SizedBox(
                                width: 50.0,
                                height: 50.0,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    FlutterFlowTheme.of(context).buttonPrimary1,
                                  ),
                                ),
                              ),
                            ),
                            // Customize what your widget looks like when it's loading another page.
                            newPageProgressIndicatorBuilder: (_) => Center(
                              child: SizedBox(
                                width: 50.0,
                                height: 50.0,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    FlutterFlowTheme.of(context).buttonPrimary1,
                                  ),
                                ),
                              ),
                            ),

                            itemBuilder: (context, _, foodListRoIndex) {
                              final foodListRoItem = _model
                                  .listViewPagingController1!
                                  .itemList![foodListRoIndex];
                              return whitelableapp_components_library_zjscap_util
                                  .wrapWithModel(
                                model: _model.foodCardModels1.getModel(
                                  foodListRoIndex.toString(),
                                  foodListRoIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodCardWidget(
                                  key: Key(
                                    'Key2ww_${foodListRoIndex.toString()}',
                                  ),
                                  imageSize: 64.0,
                                  imageRadius: 8.0,
                                  image: getJsonField(
                                    foodListRoItem,
                                    r'''$.image''',
                                  ).toString(),
                                  itemName: getJsonField(
                                    foodListRoItem,
                                    r'''$.name''',
                                  ).toString(),
                                  foodStatus: getJsonField(
                                    foodListRoItem,
                                    r'''$.user_important_text''',
                                  ).toString(),
                                  progressValue: valueOrDefault<double>(
                                    functions.getFoodImportancePercentage(
                                        getJsonField(
                                      foodListRoItem,
                                      r'''$.user_importance_val''',
                                    )),
                                    1.0,
                                  ),
                                  isFavourite: (int input) {
                                    return input == 1 ? true : false;
                                  }(getJsonField(
                                    foodListRoItem,
                                    r'''$.user_fav''',
                                  )),
                                  subtextColor: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  favIconAppear: true,
                                  bgGradientLeft: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  bgGradientRight: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  onFavouriteTapAction: () async {},
                                  onCardTapAction: () async {
                                    await widget.allFoodTabCardAction?.call(
                                      getJsonField(
                                        foodListRoItem,
                                        r'''$.id''',
                                      ),
                                      getJsonField(
                                        foodListRoItem,
                                        r'''$.props.common.kcal''',
                                      ).toString(),
                                      getJsonField(
                                        foodListRoItem,
                                        r'''$.props.carbs''',
                                      ),
                                      getJsonField(
                                        foodListRoItem,
                                        r'''$.props.fat_total''',
                                      ),
                                      getJsonField(
                                        foodListRoItem,
                                        r'''$.props.protein''',
                                      ),
                                      getJsonField(
                                        foodListRoItem,
                                        r'''$.props.vitamins''',
                                      ),
                                      getJsonField(
                                        foodListRoItem,
                                        r'''$.props.mineral''',
                                      ),
                                      getJsonField(
                                        foodListRoItem,
                                        r'''$.image''',
                                      ).toString(),
                                      getJsonField(
                                        foodListRoItem,
                                        r'''$.name''',
                                      ).toString(),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                if (_model.selectedTab == 'Recipes')
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                      ),
                      child: Builder(
                        builder: (context) {
                          final recipesDataRow = _model.recipesData.toList();

                          return ListView.separated(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              0,
                              0,
                              16.0,
                            ),
                            scrollDirection: Axis.vertical,
                            itemCount: recipesDataRow.length,
                            separatorBuilder: (_, __) => SizedBox(height: 16.0),
                            itemBuilder: (context, recipesDataRowIndex) {
                              final recipesDataRowItem =
                                  recipesDataRow[recipesDataRowIndex];
                              return whitelableapp_components_library_zjscap_util
                                  .wrapWithModel(
                                model: _model.recipeCardModels1.getModel(
                                  recipesDataRowIndex.toString(),
                                  recipesDataRowIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodCardWidget(
                                  key: Key(
                                    'Key0by_${recipesDataRowIndex.toString()}',
                                  ),
                                  imageSize: 84.0,
                                  imageRadius: 8.0,
                                  image: getJsonField(
                                    recipesDataRowItem,
                                    r'''$.images[0]''',
                                  ).toString(),
                                  itemName: getJsonField(
                                    recipesDataRowItem,
                                    r'''$.title''',
                                  ).toString(),
                                  foodStatus: getJsonField(
                                    recipesDataRowItem,
                                    r'''$.importance_text''',
                                  ).toString(),
                                  progressValue: valueOrDefault<double>(
                                    functions.getFoodImportancePercentage(
                                        getJsonField(
                                      recipesDataRowItem,
                                      r'''$.importance_val''',
                                    )),
                                    1.0,
                                  ),
                                  isFavourite: false,
                                  subtextColor: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  favIconAppear: true,
                                  bgGradientLeft: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  bgGradientRight: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  onFavouriteTapAction: () async {},
                                  onCardTapAction: () async {
                                    await widget.recipesTabCardAction?.call(
                                      getJsonField(
                                        recipesDataRowItem,
                                        r'''$.id''',
                                      ),
                                      '1000',
                                      getJsonField(
                                        recipesDataRowItem,
                                        r'''$.images[0]''',
                                      ).toString(),
                                      getJsonField(
                                        recipesDataRowItem,
                                        r'''$.title''',
                                      ).toString(),
                                      'None',
                                      getJsonField(
                                        recipesDataRowItem,
                                        r'''$.cook_time''',
                                      ).toString(),
                                      getJsonField(
                                        recipesDataRowItem,
                                        r'''$.serves''',
                                      ).toString(),
                                    );
                                  },
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                if (_model.selectedTab == 'Saved Meals')
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                      ),
                      child: Builder(
                        builder: (context) {
                          final savedMealsRow = _model.recipesData.toList();

                          return ListView.separated(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              0,
                              0,
                              16.0,
                            ),
                            scrollDirection: Axis.vertical,
                            itemCount: savedMealsRow.length,
                            separatorBuilder: (_, __) => SizedBox(height: 16.0),
                            itemBuilder: (context, savedMealsRowIndex) {
                              final savedMealsRowItem =
                                  savedMealsRow[savedMealsRowIndex];
                              return whitelableapp_components_library_zjscap_util
                                  .wrapWithModel(
                                model: _model.recipeCardModels2.getModel(
                                  savedMealsRowIndex.toString(),
                                  savedMealsRowIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodCardWidget(
                                  key: Key(
                                    'Keywu6_${savedMealsRowIndex.toString()}',
                                  ),
                                  imageSize: 84.0,
                                  imageRadius: 8.0,
                                  image: getJsonField(
                                    savedMealsRowItem,
                                    r'''$.images[0]''',
                                  ).toString(),
                                  itemName: getJsonField(
                                    savedMealsRowItem,
                                    r'''$.title''',
                                  ).toString(),
                                  foodStatus: getJsonField(
                                    savedMealsRowItem,
                                    r'''$.importance_text''',
                                  ).toString(),
                                  progressValue: valueOrDefault<double>(
                                    functions.getFoodImportancePercentage(
                                        getJsonField(
                                      savedMealsRowItem,
                                      r'''$.importance_val''',
                                    )),
                                    1.0,
                                  ),
                                  isFavourite: false,
                                  subtextColor: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  favIconAppear: true,
                                  bgGradientLeft: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  bgGradientRight: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  onFavouriteTapAction: () async {},
                                  onCardTapAction: () async {
                                    await widget.savedMealsTabCardAction?.call(
                                      getJsonField(
                                        savedMealsRowItem,
                                        r'''$.id''',
                                      ),
                                      '1000',
                                      getJsonField(
                                        savedMealsRowItem,
                                        r'''$.images[0]''',
                                      ).toString(),
                                      getJsonField(
                                        savedMealsRowItem,
                                        r'''$.title''',
                                      ).toString(),
                                      'None',
                                      valueOrDefault<String>(
                                        getJsonField(
                                          savedMealsRowItem,
                                          r'''$.cook_time''',
                                        )?.toString(),
                                        '0',
                                      ),
                                      valueOrDefault<String>(
                                        getJsonField(
                                          savedMealsRowItem,
                                          r'''$.serves''',
                                        )?.toString(),
                                        '1',
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                if (false)
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                      ),
                      child: RefreshIndicator(
                        color: FlutterFlowTheme.of(context).buttonPrimary1,
                        onRefresh: () async {
                          safeSetState(() =>
                              _model.listViewPagingController4?.refresh());
                          await _model.waitForOnePageForListView4();
                        },
                        child:
                            PagedListView<ApiPagingParams, dynamic>.separated(
                          pagingController: _model.setListViewController4(
                            (nextPageMarker) =>
                                FoodGuideGroup.getAllFoodCall.call(
                              page: valueOrDefault<String>(
                                nextPageMarker.nextPageNumber.toString(),
                                '1',
                              ),
                            ),
                          ),
                          padding: EdgeInsets.fromLTRB(
                            0,
                            0,
                            0,
                            16.0,
                          ),
                          reverse: false,
                          scrollDirection: Axis.vertical,
                          separatorBuilder: (_, __) => SizedBox(height: 16.0),
                          builderDelegate: PagedChildBuilderDelegate<dynamic>(
                            // Customize what your widget looks like when it's loading the first page.
                            firstPageProgressIndicatorBuilder: (_) => Center(
                              child: SizedBox(
                                width: 50.0,
                                height: 50.0,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    FlutterFlowTheme.of(context).buttonPrimary1,
                                  ),
                                ),
                              ),
                            ),
                            // Customize what your widget looks like when it's loading another page.
                            newPageProgressIndicatorBuilder: (_) => Center(
                              child: SizedBox(
                                width: 50.0,
                                height: 50.0,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    FlutterFlowTheme.of(context).buttonPrimary1,
                                  ),
                                ),
                              ),
                            ),

                            itemBuilder: (context, _, foodListRowIndex) {
                              final foodListRowItem = _model
                                  .listViewPagingController4!
                                  .itemList![foodListRowIndex];
                              return whitelableapp_components_library_zjscap_util
                                  .wrapWithModel(
                                model: _model.foodCardModels2.getModel(
                                  foodListRowIndex.toString(),
                                  foodListRowIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodCardWidget(
                                  key: Key(
                                    'Keyd2t_${foodListRowIndex.toString()}',
                                  ),
                                  imageSize: 84.0,
                                  imageRadius: 8.0,
                                  image: getJsonField(
                                    foodListRowItem,
                                    r'''$.image''',
                                  ).toString(),
                                  itemName: getJsonField(
                                    foodListRowItem,
                                    r'''$.name''',
                                  ).toString(),
                                  foodStatus: getJsonField(
                                    foodListRowItem,
                                    r'''$.user_important_text''',
                                  ).toString(),
                                  progressValue: valueOrDefault<double>(
                                    functions.getFoodImportancePercentage(
                                        getJsonField(
                                      foodListRowItem,
                                      r'''$.user_importance_val''',
                                    )),
                                    1.0,
                                  ),
                                  isFavourite: false,
                                  subtextColor: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  favIconAppear: true,
                                  bgGradientLeft: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  bgGradientRight: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  onFavouriteTapAction: () async {},
                                  onCardTapAction: () async {
                                    context.pushNamed(
                                      FoodDiarySelectFoodDetailScreenWidget
                                          .routeName,
                                      queryParameters: {
                                        'foodId': serializeParam(
                                          getJsonField(
                                            foodListRowItem,
                                            r'''$.id''',
                                          ),
                                          ParamType.int,
                                        ),
                                        'calories': serializeParam(
                                          getJsonField(
                                            foodListRowItem,
                                            r'''$.props.common.kcal''',
                                          ).toString(),
                                          ParamType.String,
                                        ),
                                        'carbsContent': serializeParam(
                                          getJsonField(
                                            foodListRowItem,
                                            r'''$.props.carbs''',
                                          ),
                                          ParamType.JSON,
                                        ),
                                        'fatContent': serializeParam(
                                          getJsonField(
                                            foodListRowItem,
                                            r'''$.props.fat_total''',
                                          ),
                                          ParamType.JSON,
                                        ),
                                        'proteinContent': serializeParam(
                                          getJsonField(
                                            foodListRowItem,
                                            r'''$.props.protein''',
                                          ),
                                          ParamType.JSON,
                                        ),
                                        'vitaminsContent': serializeParam(
                                          getJsonField(
                                            foodListRowItem,
                                            r'''$.props.vitamins''',
                                          ),
                                          ParamType.JSON,
                                        ),
                                        'mineralContent': serializeParam(
                                          getJsonField(
                                            foodListRowItem,
                                            r'''$.props.mineral''',
                                          ),
                                          ParamType.JSON,
                                        ),
                                        'image': serializeParam(
                                          getJsonField(
                                            foodListRowItem,
                                            r'''$.image''',
                                          ).toString(),
                                          ParamType.String,
                                        ),
                                        'foodTitle': serializeParam(
                                          getJsonField(
                                            foodListRowItem,
                                            r'''$.name''',
                                          ).toString(),
                                          ParamType.String,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                if (_model.selectedTab == 'Favorites')
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                      ),
                      child: Builder(
                        builder: (context) {
                          final favoritesRow = _model.recipesData.toList();

                          return ListView.separated(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              0,
                              0,
                              16.0,
                            ),
                            scrollDirection: Axis.vertical,
                            itemCount: favoritesRow.length,
                            separatorBuilder: (_, __) => SizedBox(height: 16.0),
                            itemBuilder: (context, favoritesRowIndex) {
                              final favoritesRowItem =
                                  favoritesRow[favoritesRowIndex];
                              return whitelableapp_components_library_zjscap_util
                                  .wrapWithModel(
                                model: _model.recipeCardModels3.getModel(
                                  favoritesRowIndex.toString(),
                                  favoritesRowIndex,
                                ),
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodCardWidget(
                                  key: Key(
                                    'Keyism_${favoritesRowIndex.toString()}',
                                  ),
                                  imageSize: 84.0,
                                  imageRadius: 8.0,
                                  image: getJsonField(
                                    favoritesRowItem,
                                    r'''$.images[0]''',
                                  ).toString(),
                                  itemName: getJsonField(
                                    favoritesRowItem,
                                    r'''$.title''',
                                  ).toString(),
                                  foodStatus: getJsonField(
                                    favoritesRowItem,
                                    r'''$.importance_text''',
                                  ).toString(),
                                  progressValue: valueOrDefault<double>(
                                    functions.getFoodImportancePercentage(
                                        getJsonField(
                                      favoritesRowItem,
                                      r'''$.importance_val''',
                                    )),
                                    1.0,
                                  ),
                                  isFavourite: false,
                                  subtextColor: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  favIconAppear: true,
                                  bgGradientLeft: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  bgGradientRight: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  onFavouriteTapAction: () async {},
                                  onCardTapAction: () async {
                                    await widget.favoritesTabCardAction?.call(
                                      getJsonField(
                                        favoritesRowItem,
                                        r'''$.id''',
                                      ),
                                      getJsonField(
                                        favoritesRowItem,
                                        r'''$.props.common.kcal''',
                                      ).toString(),
                                      getJsonField(
                                        favoritesRowItem,
                                        r'''$.props.carbs''',
                                      ),
                                      getJsonField(
                                        favoritesRowItem,
                                        r'''$.props.fat_total''',
                                      ),
                                      getJsonField(
                                        favoritesRowItem,
                                        r'''$.props.protein''',
                                      ),
                                      getJsonField(
                                        favoritesRowItem,
                                        r'''$.props.vitamins''',
                                      ),
                                      getJsonField(
                                        favoritesRowItem,
                                        r'''$.props.mineral''',
                                      ),
                                      getJsonField(
                                        favoritesRowItem,
                                        r'''$.image''',
                                      ).toString(),
                                      getJsonField(
                                        favoritesRowItem,
                                        r'''$.name''',
                                      ).toString(),
                                    );
                                  },
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ].divide(SizedBox(height: 10.0)),
      ),
    );
  }
}

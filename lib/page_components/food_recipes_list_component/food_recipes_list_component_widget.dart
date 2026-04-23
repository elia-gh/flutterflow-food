import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:whitelableapp_components_library_zjscap/app_state.dart'
    as whitelableapp_components_library_zjscap_app_state;
import 'package:whitelableapp_components_library_zjscap/cards/food_column_card/food_column_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/tabs/tab/tab_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'food_recipes_list_component_model.dart';
export 'food_recipes_list_component_model.dart';

class FoodRecipesListComponentWidget extends StatefulWidget {
  const FoodRecipesListComponentWidget({
    super.key,
    this.header,
    this.recipeCardOnTapAction,
    this.suggestedRecipeCardOnTapAction,
  });

  final Widget Function()? header;
  final Future Function(int? recipeId)? recipeCardOnTapAction;
  final Future Function(int? recipeId)? suggestedRecipeCardOnTapAction;

  @override
  State<FoodRecipesListComponentWidget> createState() =>
      _FoodRecipesListComponentWidgetState();
}

class _FoodRecipesListComponentWidgetState
    extends State<FoodRecipesListComponentWidget> {
  late FoodRecipesListComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodRecipesListComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.wait([
        Future(() async {
          _model.suggestedRecipeList =
              await RecipesGroup.randomListOfRecipeIdeasCall.call(
            page: '1',
          );

          _model.suggestedRecipesList = RecipesGroup.randomListOfRecipeIdeasCall
              .recipiesList(
                (_model.suggestedRecipeList?.jsonBody ?? ''),
              )!
              .toList()
              .cast<dynamic>();
          safeSetState(() {});
        }),
        Future(() async {
          _model.allRecipeList = await RecipesGroup.getRecipeCall.call(
            page: 1,
          );

          _model.allRecipesList = RecipesGroup.getRecipeCall
              .foodRecipeList(
                (_model.allRecipeList?.jsonBody ?? ''),
              )!
              .toList()
              .cast<dynamic>();
          safeSetState(() {});
        }),
        Future(() async {
          _model.favouritesRecipeList =
              await RecipesGroup.getSavedRecipeCall.call();

          _model.favouriteRecipesList = RecipesGroup.getSavedRecipeCall
              .favouritesRecipeList(
                (_model.favouritesRecipeList?.jsonBody ?? ''),
              )!
              .toList()
              .cast<dynamic>();
          safeSetState(() {});
        }),
        Future(() async {
          _model.savedRecipeList = await RecipesGroup.getSavedRecipeCall.call();

          _model.savedRecipesList =
              _model.savedRecipesList.toList().cast<dynamic>();
          safeSetState(() {});
        }),
      ]);
      _model.localSelectedTab = 'Suggested';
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
    context.watch<FFAppState>();
    context
        .watch<whitelableapp_components_library_zjscap_app_state.FFAppState>();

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
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 10.0),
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
                tabList: FFAppState().recipeTabList,
                textColor: FlutterFlowTheme.of(context).primaryText,
                initialSelectedTab: 'Suggested',
                onTap: () async {
                  _model.localSelectedTab = _model.tabModel.selectedTab;
                  safeSetState(() {});
                },
              ),
            ),
          ),
          if (_model.localSelectedTab == 'All Recipes')
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                child: Builder(
                  builder: (context) {
                    final foodRecipeRow = _model.allRecipesList.toList();

                    return GridView.builder(
                      padding: EdgeInsets.zero,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10.0,
                        mainAxisSpacing: 10.0,
                        childAspectRatio: 0.8,
                      ),
                      scrollDirection: Axis.vertical,
                      itemCount: foodRecipeRow.length,
                      itemBuilder: (context, foodRecipeRowIndex) {
                        final foodRecipeRowItem =
                            foodRecipeRow[foodRecipeRowIndex];
                        return whitelableapp_components_library_zjscap_util
                            .wrapWithModel(
                          model: _model.foodColumnCardRecipeModels.getModel(
                            foodRecipeRowIndex.toString(),
                            foodRecipeRowIndex,
                          ),
                          updateCallback: () => safeSetState(() {}),
                          child: whitelableapp_components_library_zjscap
                              .FoodColumnCardWidget(
                            key: Key(
                              'Keyvd4_${foodRecipeRowIndex.toString()}',
                            ),
                            itemName: getJsonField(
                              foodRecipeRowItem,
                              r'''$.title''',
                            ).toString(),
                            status: getJsonField(
                              foodRecipeRowItem,
                              r'''$.importance_text''',
                            ).toString(),
                            percentageValue: (getJsonField(
                                      foodRecipeRowItem,
                                      r'''$.importance_val''',
                                    ) *
                                    20)
                                .toDouble(),
                            duration: getJsonField(
                              foodRecipeRowItem,
                              r'''$.cook_time''',
                            ),
                            isFavourite: (int? value) {
                              return value == 1 ||
                                  value?.toString().trim().toLowerCase() == '1';
                            }(getJsonField(
                              foodRecipeRowItem,
                              r'''$.user_fav''',
                            )),
                            xPadding: 8.0,
                            yPadding: 8.0,
                            imageheight: 151.0,
                            showBadge: true,
                            imageurl: getJsonField(
                              foodRecipeRowItem,
                              r'''$.images[0]''',
                            ).toString(),
                            showDurationRow: true,
                            ingredientCount: getJsonField(
                              foodRecipeRowItem,
                              r'''$.ingredient_count''',
                            ).toString(),
                            showInnerCircle: true,
                            onFavouriteTapAction: () async {
                              if (functions
                                      .convertJsonToInt(getJsonField(
                                        foodRecipeRowItem,
                                        r'''$.user_fav''',
                                      ))
                                      .toString() ==
                                  '1') {
                                _model.removefavoriterecipe = await RecipesGroup
                                    .removeFavouriteRecipeForAUserCall
                                    .call(
                                  id: getJsonField(
                                    foodRecipeRowItem,
                                    r'''$.id''',
                                  ),
                                );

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
                                _model.addfavoriterecipe = await RecipesGroup
                                    .setFavoriteRecipeForUserCall
                                    .call(
                                  id: getJsonField(
                                    foodRecipeRowItem,
                                    r'''$.id''',
                                  ),
                                );

                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Alert'),
                                      content: Text(
                                          'Successfully added this recipe to favorites list'),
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
                            onCardTapAction: () async {
                              await widget.recipeCardOnTapAction?.call(
                                getJsonField(
                                  foodRecipeRowItem,
                                  r'''$.id''',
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
          if (_model.localSelectedTab == 'Suggested')
            Expanded(
              child: Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final recipeSuggestionRow =
                          _model.suggestedRecipesList.toList();

                      return GridView.builder(
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                          childAspectRatio: 0.7,
                        ),
                        scrollDirection: Axis.vertical,
                        itemCount: recipeSuggestionRow.length,
                        itemBuilder: (context, recipeSuggestionRowIndex) {
                          final recipeSuggestionRowItem =
                              recipeSuggestionRow[recipeSuggestionRowIndex];
                          return whitelableapp_components_library_zjscap_util
                              .wrapWithModel(
                            model:
                                _model.foodColumnCardSuggestionModels1.getModel(
                              recipeSuggestionRowIndex.toString(),
                              recipeSuggestionRowIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: whitelableapp_components_library_zjscap
                                .FoodColumnCardWidget(
                              key: Key(
                                'Keyixl_${recipeSuggestionRowIndex.toString()}',
                              ),
                              itemName: getJsonField(
                                recipeSuggestionRowItem,
                                r'''$.title''',
                              ).toString(),
                              status: getJsonField(
                                recipeSuggestionRowItem,
                                r'''$.importance_text''',
                              ).toString(),
                              percentageValue:
                                  (functions.getFoodImportancePercentage(
                                              getJsonField(
                                            recipeSuggestionRowItem,
                                            r'''$.importance_val''',
                                          )) *
                                          100)
                                      .toDouble(),
                              duration: getJsonField(
                                recipeSuggestionRowItem,
                                r'''$.cook_time''',
                              ),
                              isFavourite: false,
                              xPadding: 10.0,
                              imageheight: 200.0,
                              showBadge: true,
                              imageurl: getJsonField(
                                recipeSuggestionRowItem,
                                r'''$.images[0]''',
                              ).toString(),
                              showDurationRow: true,
                              ingredientCount: getJsonField(
                                recipeSuggestionRowItem,
                                r'''$.ingredient_count''',
                              ).toString(),
                              onFavouriteTapAction: () async {},
                              onCardTapAction: () async {
                                await widget.suggestedRecipeCardOnTapAction
                                    ?.call(
                                  getJsonField(
                                    recipeSuggestionRowItem,
                                    r'''$.id''',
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
            ),
          if (_model.localSelectedTab == 'Favourites')
            Expanded(
              child: Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final recipeSuggestionRow =
                          _model.suggestedRecipesList.toList();

                      return GridView.builder(
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                          childAspectRatio: 0.7,
                        ),
                        scrollDirection: Axis.vertical,
                        itemCount: recipeSuggestionRow.length,
                        itemBuilder: (context, recipeSuggestionRowIndex) {
                          final recipeSuggestionRowItem =
                              recipeSuggestionRow[recipeSuggestionRowIndex];
                          return whitelableapp_components_library_zjscap_util
                              .wrapWithModel(
                            model:
                                _model.foodColumnCardSuggestionModels2.getModel(
                              recipeSuggestionRowIndex.toString(),
                              recipeSuggestionRowIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: whitelableapp_components_library_zjscap
                                .FoodColumnCardWidget(
                              key: Key(
                                'Key4nt_${recipeSuggestionRowIndex.toString()}',
                              ),
                              itemName: getJsonField(
                                recipeSuggestionRowItem,
                                r'''$.title''',
                              ).toString(),
                              status: getJsonField(
                                recipeSuggestionRowItem,
                                r'''$.importance_text''',
                              ).toString(),
                              percentageValue:
                                  (functions.getFoodImportancePercentage(
                                              getJsonField(
                                            recipeSuggestionRowItem,
                                            r'''$.importance_val''',
                                          )) *
                                          100)
                                      .toDouble(),
                              duration: getJsonField(
                                recipeSuggestionRowItem,
                                r'''$.cook_time''',
                              ),
                              isFavourite: false,
                              xPadding: 10.0,
                              imageheight: 200.0,
                              showBadge: true,
                              imageurl: getJsonField(
                                recipeSuggestionRowItem,
                                r'''$.images[0]''',
                              ).toString(),
                              showDurationRow: true,
                              ingredientCount: getJsonField(
                                recipeSuggestionRowItem,
                                r'''$.ingredient_count''',
                              ).toString(),
                              showInnerCircle: false,
                              onFavouriteTapAction: () async {},
                              onCardTapAction: () async {
                                await widget.suggestedRecipeCardOnTapAction
                                    ?.call(
                                  getJsonField(
                                    recipeSuggestionRowItem,
                                    r'''$.id''',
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
            ),
          if (_model.localSelectedTab == 'Saved')
            Expanded(
              child: Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Builder(
                    builder: (context) {
                      final recipeSavedRow = _model.savedRecipesList.toList();

                      return GridView.builder(
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                          childAspectRatio: 0.7,
                        ),
                        scrollDirection: Axis.vertical,
                        itemCount: recipeSavedRow.length,
                        itemBuilder: (context, recipeSavedRowIndex) {
                          final recipeSavedRowItem =
                              recipeSavedRow[recipeSavedRowIndex];
                          return whitelableapp_components_library_zjscap_util
                              .wrapWithModel(
                            model:
                                _model.foodColumnCardSuggestionModels3.getModel(
                              recipeSavedRowIndex.toString(),
                              recipeSavedRowIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: whitelableapp_components_library_zjscap
                                .FoodColumnCardWidget(
                              key: Key(
                                'Keyje4_${recipeSavedRowIndex.toString()}',
                              ),
                              itemName: getJsonField(
                                recipeSavedRowItem,
                                r'''$.title''',
                              ).toString(),
                              status: getJsonField(
                                recipeSavedRowItem,
                                r'''$.importance_text''',
                              ).toString(),
                              percentageValue:
                                  (functions.getFoodImportancePercentage(
                                              getJsonField(
                                            recipeSavedRowItem,
                                            r'''$.importance_val''',
                                          )) *
                                          100)
                                      .toDouble(),
                              duration: getJsonField(
                                recipeSavedRowItem,
                                r'''$.cook_time''',
                              ),
                              isFavourite: false,
                              xPadding: 10.0,
                              imageheight: 200.0,
                              showBadge: true,
                              imageurl: getJsonField(
                                recipeSavedRowItem,
                                r'''$.images[0]''',
                              ).toString(),
                              showDurationRow: true,
                              ingredientCount: getJsonField(
                                recipeSavedRowItem,
                                r'''$.ingredient_count''',
                              ).toString(),
                              showInnerCircle: false,
                              onFavouriteTapAction: () async {},
                              onCardTapAction: () async {
                                await widget.suggestedRecipeCardOnTapAction
                                    ?.call(
                                  getJsonField(
                                    recipeSavedRowItem,
                                    r'''$.id''',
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
            ),
        ].divide(SizedBox(height: 10.0)),
      ),
    );
  }
}

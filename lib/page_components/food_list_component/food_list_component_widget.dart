import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'dart:async';
import 'package:ff_commons/api_requests/api_paging_params.dart';
import 'package:whitelableapp_components_library_zjscap/cards/cardcomponents/item_slider_button/item_slider_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/cardcomponents/slidable_list_item/slidable_list_item_widget.dart'
    as whitelableapp_components_library_zjscap;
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
import 'food_list_component_model.dart';
export 'food_list_component_model.dart';

class FoodListComponentWidget extends StatefulWidget {
  const FoodListComponentWidget({
    super.key,
    this.trueStatus,
    this.header,
    this.foodRowOnTapAction,
  });

  final int? trueStatus;
  final Widget Function()? header;
  final Future Function(
      int? foodId,
      String? calories,
      dynamic carbsContent,
      dynamic fatContent,
      dynamic proteinContent,
      dynamic vitaminsContent,
      dynamic mineralContent,
      bool? isFavorite)? foodRowOnTapAction;

  @override
  State<FoodListComponentWidget> createState() =>
      _FoodListComponentWidgetState();
}

class _FoodListComponentWidgetState extends State<FoodListComponentWidget> {
  late FoodListComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodListComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.categoryResultResponse =
          await FoodListNewGroup.gETFoodCategoriesCall.call();

      _model.tabsList = functions
          .extractCategoryNames((_model.categoryResultResponse?.jsonBody ?? ''))
          .toList()
          .cast<String>();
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
                tabList: _model.tabsList,
                textColor: FlutterFlowTheme.of(context).primaryText,
                initialSelectedTab: 'Vegetables',
                onTap: () async {},
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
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
                    safeSetState(
                        () => _model.listViewPagingController?.refresh());
                    await _model.waitForOnePageForListView();
                  },
                  child: PagedListView<ApiPagingParams, dynamic>.separated(
                    pagingController: _model.setListViewController(
                      (nextPageMarker) => FoodGuideGroup.getAllFoodCall.call(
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
                        final foodListRowItem = _model.listViewPagingController!
                            .itemList![foodListRowIndex];
                        return whitelableapp_components_library_zjscap_util
                            .wrapWithModel(
                          model: _model.slidableListItemModels.getModel(
                            foodListRowIndex.toString(),
                            foodListRowIndex,
                          ),
                          updateCallback: () => safeSetState(() {}),
                          child: whitelableapp_components_library_zjscap
                              .SlidableListItemWidget(
                            key: Key(
                              'Keyu2v_${foodListRowIndex.toString()}',
                            ),
                            frontButton1Width: 100.0,
                            reatButton1Width: 100.0,
                            sliderInnerBGColor: Color(0xFF171210),
                            rearButton2Width: 100.0,
                            frontButton2Width: 100.0,
                            has2ndButton: true,
                            rearButton1OnTapAction: () async {
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Added to Shopping List!'),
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
                            frontButton1OnTapAction: () async {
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
                            },
                            rearButton2TapAction: () async {
                              context
                                  .pushNamed(FoodRecipesListWidget.routeName);
                            },
                            frontButton2TapAction: () async {
                              await showDialog(
                                context: context,
                                builder: (alertDialogContext) {
                                  return AlertDialog(
                                    title: Text('Alert'),
                                    content:
                                        Text('No Prefer not to eat API yet'),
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
                            content: () =>
                                whitelableapp_components_library_zjscap
                                    .FoodCardWidget(
                              imageSize: 64.0,
                              imageRadius: 10.0,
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
                              progressValue: functions
                                  .getFoodImportancePercentage(getJsonField(
                                foodListRowItem,
                                r'''$.user_importance_val''',
                              )),
                              isFavourite: (int input) {
                                return input == 1 ? true : false;
                              }(getJsonField(
                                foodListRowItem,
                                r'''$.user_fav''',
                              )),
                              subtextColor: Color(0x00000000),
                              subText: '',
                              favIconAppear: true,
                              bgGradientLeft:
                                  FlutterFlowTheme.of(context).bGCardPrimary1,
                              bgGradientRight:
                                  FlutterFlowTheme.of(context).bGCardPrimary2,
                              onFavouriteTapAction: () async {
                                if (functions.convertToInt(getJsonField(
                                      foodListRowItem,
                                      r'''$.user_fav''',
                                    ).toString()) ==
                                    widget.trueStatus) {
                                  _model.apiResult7d5 = await FoodGuideGroup
                                      .removeFavouriteRecipeForUserCall
                                      .call(
                                    id: getJsonField(
                                      foodListRowItem,
                                      r'''$.id''',
                                    ),
                                  );

                                  await showDialog(
                                    context: context,
                                    builder: (alertDialogContext) {
                                      return AlertDialog(
                                        title: Text('Alert'),
                                        content: Text(
                                            'Removed from Favorites list!'),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(
                                                alertDialogContext),
                                            child: Text('Ok'),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                } else {
                                  _model.apiResultsmk = await FoodGuideGroup
                                      .saveFavFoodToUserCall
                                      .call(
                                    id: getJsonField(
                                      foodListRowItem,
                                      r'''$.id''',
                                    ),
                                  );

                                  await showDialog(
                                    context: context,
                                    builder: (alertDialogContext) {
                                      return AlertDialog(
                                        title: Text('Alert'),
                                        content:
                                            Text('Added to Favorites list!'),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(
                                                alertDialogContext),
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
                                await widget.foodRowOnTapAction?.call(
                                  getJsonField(
                                    foodListRowItem,
                                    r'''$.id''',
                                  ),
                                  getJsonField(
                                    foodListRowItem,
                                    r'''$.props.common.kcal''',
                                  ).toString(),
                                  getJsonField(
                                    foodListRowItem,
                                    r'''$.props.carbs''',
                                  ),
                                  getJsonField(
                                    foodListRowItem,
                                    r'''$.props.fat_total''',
                                  ),
                                  getJsonField(
                                    foodListRowItem,
                                    r'''$.props.protein''',
                                  ),
                                  getJsonField(
                                    foodListRowItem,
                                    r'''$.props.vitamins''',
                                  ),
                                  getJsonField(
                                    foodListRowItem,
                                    r'''$.props.mineral''',
                                  ),
                                  (int input) {
                                    return input == 1 ? true : false;
                                  }(getJsonField(
                                    foodListRowItem,
                                    r'''$.user_fav''',
                                  )),
                                );
                              },
                            ),
                            rearButton1: () =>
                                whitelableapp_components_library_zjscap
                                    .ItemSliderButtonWidget(
                              icon: Icon(
                                Icons.shopping_cart_outlined,
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                size: 16.0,
                              ),
                              label: 'Add to list',
                              fontCololr:
                                  FlutterFlowTheme.of(context).textSecondary,
                              fontSize: 14.0,
                            ),
                            frontButton1: () =>
                                whitelableapp_components_library_zjscap
                                    .ItemSliderButtonWidget(
                              icon: Icon(
                                Icons.warning_amber_rounded,
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                size: 16.0,
                              ),
                              label: 'Mark as Allergy',
                              fontCololr:
                                  FlutterFlowTheme.of(context).textSecondary,
                              fontSize: 14.0,
                            ),
                            rearButton2: () =>
                                whitelableapp_components_library_zjscap
                                    .ItemSliderButtonWidget(
                              icon: Icon(
                                Icons.receipt_outlined,
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                size: 16.0,
                              ),
                              label: 'See recipes',
                              fontCololr:
                                  FlutterFlowTheme.of(context).textSecondary,
                              fontSize: 14.0,
                            ),
                            frontButton2: () =>
                                whitelableapp_components_library_zjscap
                                    .ItemSliderButtonWidget(
                              icon: Icon(
                                Icons.close_rounded,
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                size: 16.0,
                              ),
                              label: 'Prefer not to eat',
                              fontCololr:
                                  FlutterFlowTheme.of(context).textSecondary,
                              fontSize: 14.0,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ].divide(SizedBox(height: 10.0)),
      ),
    );
  }
}

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:whitelableapp_components_library_zjscap/app_state.dart'
    as whitelableapp_components_library_zjscap_app_state;
import 'package:whitelableapp_components_library_zjscap/cards/food_card_search_recipes/food_card_search_recipes_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/recent_search_suggestion/recent_search_suggestion_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/inputs/custom_text_field/custom_text_field_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'food_recipe_search_list_component_model.dart';
export 'food_recipe_search_list_component_model.dart';

class FoodRecipeSearchListComponentWidget extends StatefulWidget {
  const FoodRecipeSearchListComponentWidget({
    super.key,
    this.headerLabel,
    this.header,
    this.onTapCancelAction,
  });

  final String? headerLabel;
  final Widget Function()? header;
  final Future Function()? onTapCancelAction;

  @override
  State<FoodRecipeSearchListComponentWidget> createState() =>
      _FoodRecipeSearchListComponentWidgetState();
}

class _FoodRecipeSearchListComponentWidgetState
    extends State<FoodRecipeSearchListComponentWidget> {
  late FoodRecipeSearchListComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodRecipeSearchListComponentModel());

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
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: whitelableapp_components_library_zjscap_util
                        .wrapWithModel(
                      model: _model.customTextFieldModel,
                      updateCallback: () => safeSetState(() {}),
                      child: whitelableapp_components_library_zjscap
                          .CustomTextFieldWidget(
                        textField: 'Type something...',
                        icon: Icon(
                          Icons.search_outlined,
                          color: FlutterFlowTheme.of(context).iconPrimary,
                          size: 20.0,
                        ),
                        borderColor:
                            FlutterFlowTheme.of(context).strokeSecondary,
                        focusBorderColor:
                            FlutterFlowTheme.of(context).strokeSecondary,
                        errorBorderColor: FlutterFlowTheme.of(context).error,
                        hasClear: false,
                        maxLines: 2,
                        hintTextLineHeight: 2,
                        borderRadius: 12.0,
                        hoverColor: Colors.transparent,
                        autofocus: false,
                        onChange: () async {
                          var _shouldSetState = false;
                          _model.foodRecipeSeachResult =
                              await RecipesGroup.getRecipeCall.call(
                            search:
                                _model.customTextFieldModel.textController.text,
                          );

                          _shouldSetState = true;
                          _model.recipeSearchResult = RecipesGroup.getRecipeCall
                              .foodRecipeList(
                                (_model.foodRecipeSeachResult?.jsonBody ?? ''),
                              )!
                              .toList()
                              .cast<dynamic>();
                          safeSetState(() {});
                          if (_model.recipeSearchResult.isNotEmpty) {
                            if ((_model.customTextFieldModel.textController
                                            .text !=
                                        '') &&
                                (_model.customTextFieldModel.textController
                                        .text !=
                                    '') &&
                                (_model.customTextFieldModel.textController
                                        .text !=
                                    '') &&
                                (FFAppState().recentSearches.contains(_model
                                        .customTextFieldModel
                                        .textController
                                        .text) ==
                                    false)) {
                              FFAppState().addToRecentSearches(_model
                                  .customTextFieldModel.textController.text);
                              safeSetState(() {});
                            } else {
                              _model.hasNoResultFound = false;
                              safeSetState(() {});
                            }

                            _model.hasNoResultFound = false;
                            safeSetState(() {});
                            if (_shouldSetState) safeSetState(() {});
                            return;
                          } else {
                            _model.hasNoResultFound = true;
                            safeSetState(() {});
                          }

                          if (_shouldSetState) safeSetState(() {});
                        },
                        onSubmit: () async {},
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      await widget.onTapCancelAction?.call();
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text(
                          'Cancel',
                          style: FlutterFlowTheme.of(context)
                              .labelMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                color:
                                    FlutterFlowTheme.of(context).buttonPrimary1,
                                letterSpacing: 0.0,
                              ),
                        ),
                      ],
                    ),
                  ),
                ].divide(SizedBox(width: 16.0)),
              ),
            ),
            Container(
              width: double.infinity,
              height: MediaQuery.sizeOf(context).height * 0.9,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    blurRadius: 25.0,
                    color: FlutterFlowTheme.of(context).dropShadowM,
                    offset: Offset(
                      0.0,
                      0.0,
                    ),
                    spreadRadius: 2.0,
                  )
                ],
                gradient: LinearGradient(
                  colors: [
                    FlutterFlowTheme.of(context).bgGradientframeTop100,
                    FlutterFlowTheme.of(context).bgGradientframeBottom100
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
                  width: 2.0,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  if (_model.hasNoResultFound ?? true)
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                      ),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 85.0, 0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.asset(
                                  Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? 'assets/images/No_Results_Dark_Mode.png'
                                      : 'assets/images/No_Results.png',
                                  width: 198.0,
                                  height: 93.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Text(
                              'No Result Found!',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    color: FlutterFlowTheme.of(context)
                                        .textPrimary,
                                    fontSize: 20.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            Text(
                              'Can’t find what you’re looking for?',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  FoodRecipesListWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                    ),
                                  },
                                );
                              },
                              child: GradientText(
                                'Try a different recipe',
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      letterSpacing: 0.0,
                                    ),
                                colors: [
                                  FlutterFlowTheme.of(context).buttonPrimary2,
                                  FlutterFlowTheme.of(context).buttonPrimary1
                                ],
                                gradientDirection: GradientDirection.ttb,
                                gradientType: GradientType.linear,
                              ),
                            ),
                          ].divide(SizedBox(height: 16.0)),
                        ),
                      ),
                    ),
                  if (_model.customTextFieldModel.textController.text == '')
                    Align(
                      alignment: AlignmentDirectional(-1.0, -1.0),
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 16.0, 16.0, 0.0),
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  valueOrDefault<String>(
                                    widget.headerLabel,
                                    'RECENT SEARCHES',
                                  ),
                                  textAlign: TextAlign.start,
                                  style: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        letterSpacing: 0.0,
                                      ),
                                ),
                                if (!_model.hasNoResultFound!)
                                  Builder(
                                    builder: (context) {
                                      final recentSearchRow =
                                          FFAppState().recentSearches.toList();

                                      return ListView.builder(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount: recentSearchRow.length,
                                        itemBuilder:
                                            (context, recentSearchRowIndex) {
                                          final recentSearchRowItem =
                                              recentSearchRow[
                                                  recentSearchRowIndex];
                                          return whitelableapp_components_library_zjscap
                                              .RecentSearchSuggestionWidget(
                                            key: Key(
                                                'Key1kz_${recentSearchRowIndex}_of_${recentSearchRow.length}'),
                                            labelText: recentSearchRowItem,
                                            leadingIcon: Icon(
                                              FFIcons.kclock,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .iconSecondary,
                                              size: 12.0,
                                            ),
                                            trailingIcon: Icon(
                                              Icons
                                                  .subdirectory_arrow_right_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .iconSecondary,
                                              size: 14.0,
                                            ),
                                            labelTextColor:
                                                FlutterFlowTheme.of(context)
                                                    .textPrimary,
                                            labelTextSize: 14.0,
                                            buttonDiameter: 28.0,
                                            buttonInnerPadding: 2.0,
                                            onTap: () async {
                                              var _shouldSetState = false;
                                              safeSetState(() {
                                                _model.customTextFieldModel
                                                        .textController?.text =
                                                    recentSearchRowItem;
                                              });
                                              _model.recipeSearchResultFromRecent =
                                                  await RecipesGroup
                                                      .getRecipeCall
                                                      .call(
                                                search: recentSearchRowItem,
                                              );

                                              _shouldSetState = true;
                                              _model.recipeSearchResult =
                                                  RecipesGroup.getRecipeCall
                                                      .foodRecipeList(
                                                        (_model.recipeSearchResultFromRecent
                                                                ?.jsonBody ??
                                                            ''),
                                                      )!
                                                      .toList()
                                                      .cast<dynamic>();
                                              safeSetState(() {});
                                              if (_model.recipeSearchResult
                                                  .isNotEmpty) {
                                                _model.hasNoResultFound = false;
                                                safeSetState(() {});
                                                if (_shouldSetState)
                                                  safeSetState(() {});
                                                return;
                                              } else {
                                                _model.hasNoResultFound = true;
                                                safeSetState(() {});
                                                if (_shouldSetState)
                                                  safeSetState(() {});
                                                return;
                                              }

                                              if (_shouldSetState)
                                                safeSetState(() {});
                                            },
                                          );
                                        },
                                      );
                                    },
                                  ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (_model.customTextFieldModel.textController.text != '')
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(),
                          shape: BoxShape.rectangle,
                        ),
                        child: Visibility(
                          visible: !_model.hasNoResultFound!,
                          child: Builder(
                            builder: (context) {
                              final foodRecipeRow =
                                  _model.recipeSearchResult.toList();

                              return ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: foodRecipeRow.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 8.0),
                                itemBuilder: (context, foodRecipeRowIndex) {
                                  final foodRecipeRowItem =
                                      foodRecipeRow[foodRecipeRowIndex];
                                  return whitelableapp_components_library_zjscap
                                      .FoodCardSearchRecipesWidget(
                                    key: Key(
                                        'Keyokn_${foodRecipeRowIndex}_of_${foodRecipeRow.length}'),
                                    imageSize: 74.0,
                                    imageRadius: 6.0,
                                    image: getJsonField(
                                      foodRecipeRowItem,
                                      r'''$.images[0]''',
                                    ).toString(),
                                    itemName: valueOrDefault<String>(
                                      getJsonField(
                                        foodRecipeRowItem,
                                        r'''$.title''',
                                      )?.toString(),
                                      'Food Recipe Title',
                                    ),
                                    foodStatus: getJsonField(
                                      foodRecipeRowItem,
                                      r'''$.importance_text''',
                                    ).toString(),
                                    progressValue:
                                        functions.getFoodImportancePercentage(
                                            getJsonField(
                                      foodRecipeRowItem,
                                      r'''$.importance_val''',
                                    )),
                                    duration: getJsonField(
                                      foodRecipeRowItem,
                                      r'''$.cook_time''',
                                    ),
                                    ingredientCount: getJsonField(
                                      foodRecipeRowItem,
                                      r'''$.ingredient_count''',
                                    ).toString(),
                                    itemNameMaxChar: 20,
                                    showFavIcon: true,
                                    showMenuIcon: true,
                                    onCardTapAction: () async {
                                      context.goNamed(
                                        FoodRecipeSingleItemDetailWidget
                                            .routeName,
                                        queryParameters: {
                                          'recipeId': serializeParam(
                                            getJsonField(
                                              foodRecipeRowItem,
                                              r'''$.id''',
                                            ),
                                            ParamType.int,
                                          ),
                                        }.withoutNulls,
                                        extra: <String, dynamic>{
                                          '__transition_info__': TransitionInfo(
                                            hasTransition: true,
                                            transitionType:
                                                PageTransitionType.fade,
                                          ),
                                        },
                                      );
                                    },
                                    favOntapAction: () async {},
                                    moreOnTapAction: () async {},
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
          ].divide(SizedBox(height: 16.0)),
        ),
      ),
    );
  }
}

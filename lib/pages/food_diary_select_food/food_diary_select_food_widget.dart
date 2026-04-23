import '/components/food_list_header/food_list_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_diary_select_food_component/food_diary_select_food_component_widget.dart';
import '/index.dart';
import 'package:whitelableapp_components_library_zjscap/app_state.dart'
    as whitelableapp_components_library_zjscap_app_state;
import 'package:whitelableapp_components_library_zjscap/filters/filter/filter_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/filters/recipe_custom_filter/recipe_custom_filter_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/filters/saved_meals_custom_filter/saved_meals_custom_filter_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'food_diary_select_food_model.dart';
export 'food_diary_select_food_model.dart';

class FoodDiarySelectFoodWidget extends StatefulWidget {
  const FoodDiarySelectFoodWidget({super.key});

  static String routeName = 'FoodDiarySelectFood';
  static String routePath = '/foodDiarySelectFood';

  @override
  State<FoodDiarySelectFoodWidget> createState() =>
      _FoodDiarySelectFoodWidgetState();
}

class _FoodDiarySelectFoodWidgetState extends State<FoodDiarySelectFoodWidget> {
  late FoodDiarySelectFoodModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDiarySelectFoodModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    context
        .watch<whitelableapp_components_library_zjscap_app_state.FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        body: SafeArea(
          top: true,
          child: wrapWithModel(
            model: _model.foodDiarySelectFoodComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodDiarySelectFoodComponentWidget(
              allFoodTabCardAction: (foodId,
                  calories,
                  carbsContent,
                  fatContent,
                  proteinContent,
                  vitaminsContent,
                  mineralContent,
                  image,
                  foodTitle) async {
                context.pushNamed(
                  FoodDiarySelectFoodDetailScreenWidget.routeName,
                  queryParameters: {
                    'foodId': serializeParam(
                      foodId,
                      ParamType.int,
                    ),
                    'calories': serializeParam(
                      calories,
                      ParamType.String,
                    ),
                    'carbsContent': serializeParam(
                      carbsContent,
                      ParamType.JSON,
                    ),
                    'fatContent': serializeParam(
                      fatContent,
                      ParamType.JSON,
                    ),
                    'proteinContent': serializeParam(
                      proteinContent,
                      ParamType.JSON,
                    ),
                    'vitaminsContent': serializeParam(
                      vitaminsContent,
                      ParamType.JSON,
                    ),
                    'mineralContent': serializeParam(
                      mineralContent,
                      ParamType.JSON,
                    ),
                    'image': serializeParam(
                      image,
                      ParamType.String,
                    ),
                    'foodTitle': serializeParam(
                      foodTitle,
                      ParamType.String,
                    ),
                  }.withoutNulls,
                );
              },
              recipesTabCardAction: (foodId, calories, image, foodTitle,
                  ingredients, minutes, servings) async {
                context.pushNamed(
                  FoodDiaryAddRecipeWidget.routeName,
                  queryParameters: {
                    'foodId': serializeParam(
                      foodId,
                      ParamType.int,
                    ),
                    'calories': serializeParam(
                      '1000',
                      ParamType.String,
                    ),
                    'image': serializeParam(
                      image,
                      ParamType.String,
                    ),
                    'foodTitle': serializeParam(
                      foodTitle,
                      ParamType.String,
                    ),
                    'ingredients': serializeParam(
                      ingredients,
                      ParamType.String,
                    ),
                    'minutes': serializeParam(
                      minutes,
                      ParamType.String,
                    ),
                    'servings': serializeParam(
                      servings,
                      ParamType.String,
                    ),
                  }.withoutNulls,
                );
              },
              savedMealsTabCardAction: (foodId, calories, image, foodTitle,
                  ingredients, minutes, servings) async {
                context.pushNamed(
                  FoodDiaryAddRecipeWidget.routeName,
                  queryParameters: {
                    'foodId': serializeParam(
                      foodId,
                      ParamType.int,
                    ),
                    'calories': serializeParam(
                      calories,
                      ParamType.String,
                    ),
                    'image': serializeParam(
                      image,
                      ParamType.String,
                    ),
                    'foodTitle': serializeParam(
                      foodTitle,
                      ParamType.String,
                    ),
                    'ingredients': serializeParam(
                      ingredients,
                      ParamType.String,
                    ),
                    'minutes': serializeParam(
                      minutes,
                      ParamType.String,
                    ),
                    'servings': serializeParam(
                      servings,
                      ParamType.String,
                    ),
                  }.withoutNulls,
                  extra: <String, dynamic>{
                    '__transition_info__': TransitionInfo(
                      hasTransition: true,
                      transitionType: PageTransitionType.leftToRight,
                      duration: Duration(milliseconds: 300),
                    ),
                  },
                );
              },
              favoritesTabCardAction: (foodId,
                  calories,
                  carbsContent,
                  fatContent,
                  proteinContent,
                  vitaminsContent,
                  mineralContent,
                  image,
                  foodTitle) async {},
              header: () => FoodListHeaderWidget(
                title: 'AI Analysis',
                desc: 'Select your food',
                onBack: () async {
                  context.safePop();
                },
                onRight: () async {
                  if (_model.foodDiarySelectFoodComponentModel.tabModel
                          .selectedTab ==
                      'All Food') {
                    await showModalBottomSheet(
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      enableDrag: false,
                      context: context,
                      builder: (context) {
                        return GestureDetector(
                          onTap: () {
                            FocusScope.of(context).unfocus();
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                          child: Padding(
                            padding: MediaQuery.viewInsetsOf(context),
                            child: whitelableapp_components_library_zjscap
                                .FilterWidget(
                              filterName: 'Filters',
                              primaryButtonName: 'Apply',
                              primaryButtonIsDisabled: false,
                              showPrimaryButton: true,
                              secondaryButtonName: 'Reset',
                              secondaryButtonIsDisabled: false,
                              buttonsWidth: 66.0,
                              buttonsHeight: 36.0,
                              buttonsFontSize: 14,
                              filterData: FFAppState().filterData,
                              filterDescription: '',
                              showSecondaryButton: true,
                              primaryButtonAction: () async {
                                Navigator.pop(context);
                              },
                              secondaryButtonAction: () async {
                                Navigator.pop(context);
                              },
                              onToggledOn: () async {},
                              onToggledOff: () async {
                                FFAppState().selectedFoodFilters = [];
                                safeSetState(() {});
                              },
                            ),
                          ),
                        );
                      },
                    ).then((value) => safeSetState(() {}));
                  } else if (_model.foodDiarySelectFoodComponentModel.tabModel
                              .selectedTab !=
                          null &&
                      _model.foodDiarySelectFoodComponentModel.tabModel
                              .selectedTab !=
                          '') {
                    await showModalBottomSheet(
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      enableDrag: false,
                      context: context,
                      builder: (context) {
                        return GestureDetector(
                          onTap: () {
                            FocusScope.of(context).unfocus();
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                          child: Padding(
                            padding: MediaQuery.viewInsetsOf(context),
                            child: Container(
                              height: MediaQuery.sizeOf(context).height * 0.8,
                              child: whitelableapp_components_library_zjscap
                                  .RecipeCustomFilterWidget(
                                filterName: 'Filters',
                                primaryButtonName: 'See Recipes',
                                primaryButtonIsDisabled: false,
                                showPrimaryButton: true,
                                secondaryButtonName: 'Reset',
                                secondaryButtonIsDisabled: false,
                                buttonsWidth: 105.0,
                                buttonsHeight: 36.0,
                                buttonsFontSize: 14,
                                foodFilterData: FFAppState().recipeFilterData,
                                filterDescription: 'Favorite Recipes',
                                showSecondaryButton: true,
                                favoriteRecipesText: 'Favorite Recipes',
                                favoriteRecipesTextColor:
                                    FlutterFlowTheme.of(context).textPrimary,
                                favoriteRecipesTextSize: 14.0,
                                foodsToIncludeText: 'FOODS TO INCLUDE',
                                foodsToIncludeTextColor:
                                    FlutterFlowTheme.of(context).textPrimary,
                                foodsToIncludeTextSize: 14.0,
                                checkBoxInitialValue: false,
                                checkedColor:
                                    FlutterFlowTheme.of(context).buttonPrimary1,
                                checkBoxBorderColor:
                                    FlutterFlowTheme.of(context)
                                        .strokeSecondary,
                                primaryButtonAction: () async {
                                  Navigator.pop(context);
                                },
                                secondaryButtonAction: () async {
                                  Navigator.pop(context);
                                },
                                onToggledOn: () async {},
                                onToggledOff: () async {
                                  FFAppState().recipeFilterData = jsonDecode(
                                      '[{\"category\":\"MEAL TYPE\",\"items\":[{\"label\":\"Vegetarian\",\"value\":\"Vegetarian\"},{\"label\":\"Vegan\",\"value\":\"Vegan\"},{\"label\":\"Grain-Free\",\"value\":\"Grain-Free\"},{\"label\":\"Dairy-Free\",\"value\":\"Dairy-Free\"}]},{\"category\":\"COURSES\",\"items\":[{\"label\":\"Main Dishes\",\"value\":\"Main Dishes\"},{\"label\":\"Desserts\",\"value\":\"Desserts\"},{\"label\":\"Side Dishes\",\"value\":\"Side Dishes\"},{\"label\":\"Appetizers\",\"value\":\"Appetizers\"},{\"label\":\"Salads\",\"value\":\"Salads\"}]},{\"category\":\"CUISINES\",\"items\":[{\"label\":\"African\",\"value\":\"African\"},{\"label\":\"American\",\"value\":\"American\"},{\"label\":\"Asian\",\"value\":\"Asian\"}]}]');
                                  safeSetState(() {});
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ).then((value) => safeSetState(() {}));
                  } else if (_model.foodDiarySelectFoodComponentModel.tabModel
                          .selectedTab ==
                      'Saved Meals') {
                    await showModalBottomSheet(
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      enableDrag: false,
                      context: context,
                      builder: (context) {
                        return GestureDetector(
                          onTap: () {
                            FocusScope.of(context).unfocus();
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                          child: Padding(
                            padding: MediaQuery.viewInsetsOf(context),
                            child: Container(
                              height: double.infinity,
                              child: whitelableapp_components_library_zjscap
                                  .SavedMealsCustomFilterWidget(
                                filterName: 'Filters',
                                primaryButtonName: 'Apply',
                                primaryButtonIsDisabled: false,
                                showPrimaryButton: true,
                                secondaryButtonName: 'Reset',
                                secondaryButtonIsDisabled: false,
                                buttonWidth: 66.0,
                                buttonHeight: 36.0,
                                buttonFontSize: 14,
                                sortOptions: [
                                  'Recently Added',
                                  'A to Z',
                                  'Z to A'
                                ],
                                showSecondaryButton: true,
                                primaryButtonAction: () async {
                                  context.pushNamed(
                                      FoodDiarySelectFoodWidget.routeName);
                                },
                                secondaryButtonAction: () async {
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ).then((value) => safeSetState(() {}));
                  } else {
                    return;
                  }
                },
                onLeft: () async {
                  await showDialog(
                    context: context,
                    builder: (alertDialogContext) {
                      return AlertDialog(
                        title: Text('Alert'),
                        content: Text('No UI yet in Figma'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(alertDialogContext),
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
      ),
    );
  }
}

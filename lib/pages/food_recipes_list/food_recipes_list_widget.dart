import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_recipes_list_component/food_recipes_list_component_widget.dart';
import '/index.dart';
import 'package:whitelableapp_components_library_zjscap/app_state.dart'
    as whitelableapp_components_library_zjscap_app_state;
import 'package:whitelableapp_components_library_zjscap/filters/recipe_custom_filter/recipe_custom_filter_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'food_recipes_list_model.dart';
export 'food_recipes_list_model.dart';

class FoodRecipesListWidget extends StatefulWidget {
  const FoodRecipesListWidget({super.key});

  static String routeName = 'FoodRecipesList';
  static String routePath = '/foodRecipesList';

  @override
  State<FoodRecipesListWidget> createState() => _FoodRecipesListWidgetState();
}

class _FoodRecipesListWidgetState extends State<FoodRecipesListWidget> {
  late FoodRecipesListModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodRecipesListModel());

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
            model: _model.foodRecipesListComponentModel,
            updateCallback: () => safeSetState(() {}),
            updateOnChange: true,
            child: FoodRecipesListComponentWidget(
              recipeCardOnTapAction: (recipeId) async {
                context.pushNamed(
                  FoodRecipeSingleItemDetailWidget.routeName,
                  queryParameters: {
                    'recipeId': serializeParam(
                      recipeId,
                      ParamType.int,
                    ),
                  }.withoutNulls,
                  extra: <String, dynamic>{
                    '__transition_info__': TransitionInfo(
                      hasTransition: true,
                      transitionType: PageTransitionType.fade,
                      duration: Duration(milliseconds: 300),
                    ),
                  },
                );
              },
              suggestedRecipeCardOnTapAction: (recipeId) async {
                context.pushNamed(
                  FoodRecipeSingleItemDetailWidget.routeName,
                  queryParameters: {
                    'recipeId': serializeParam(
                      recipeId,
                      ParamType.int,
                    ),
                  }.withoutNulls,
                  extra: <String, dynamic>{
                    '__transition_info__': TransitionInfo(
                      hasTransition: true,
                      transitionType: PageTransitionType.fade,
                      duration: Duration(milliseconds: 300),
                    ),
                  },
                );
              },
              header: () => WhitelabelAIHeaderWidget(
                description: 'Recipes',
                title: 'AI Analysis',
                isBackIconVisible: true,
                firstRightButtonIcon: FaIcon(
                  FontAwesomeIcons.search,
                  color: FlutterFlowTheme.of(context).iconPrimary,
                  size: 16.0,
                ),
                secondRightButtonIcon: Icon(
                  Icons.filter_list,
                  color: FlutterFlowTheme.of(context).iconPrimary,
                  size: 16.0,
                ),
                isFirstRightButtonVisible: true,
                isSecondRightButtonVisible: true,
                onTapNavigateBack: () async {
                  context.safePop();
                },
                firstRightButtonAction: () async {
                  context.pushNamed(
                    FoodRecipeSearchListWidget.routeName,
                    queryParameters: {
                      'query': serializeParam(
                        '',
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
                secondRightButtonAction: () async {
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
                              primaryButtonName: 'Apply',
                              primaryButtonIsDisabled: false,
                              showPrimaryButton: false,
                              secondaryButtonName: 'Reset',
                              secondaryButtonIsDisabled: false,
                              buttonsWidth: 70.0,
                              buttonsHeight: 28.0,
                              buttonsFontSize: 14,
                              foodFilterData: FFAppState().recipeFilterData,
                              filterDescription: '',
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
                                  FlutterFlowTheme.of(context).colorsBlue,
                              checkBoxBorderColor:
                                  FlutterFlowTheme.of(context).strokeSecondary,
                              primaryButtonAction: () async {
                                Navigator.pop(context);
                              },
                              secondaryButtonAction: () async {
                                Navigator.pop(context);
                              },
                              onToggledOn: () async {},
                              onToggledOff: () async {},
                            ),
                          ),
                        ),
                      );
                    },
                  ).then((value) => safeSetState(() {}));
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

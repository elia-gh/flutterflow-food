import '/components/food_diary_header/food_diary_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_diary_component/food_diary_component_widget.dart';
import '/index.dart';
import 'package:whitelableapp_components_library_zjscap/app_state.dart'
    as whitelableapp_components_library_zjscap_app_state;
import 'package:whitelableapp_components_library_zjscap/bottomsheet/food_preferences_bottomsheet/food_preferences_bottomsheet_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'food_diary_model.dart';
export 'food_diary_model.dart';

class FoodDiaryWidget extends StatefulWidget {
  const FoodDiaryWidget({super.key});

  static String routeName = 'FoodDiary';
  static String routePath = '/foodDiary';

  @override
  State<FoodDiaryWidget> createState() => _FoodDiaryWidgetState();
}

class _FoodDiaryWidgetState extends State<FoodDiaryWidget> {
  late FoodDiaryModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDiaryModel());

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
        backgroundColor: Color(0xFFDAE5ED),
        body: SafeArea(
          top: true,
          child: wrapWithModel(
            model: _model.foodDiaryComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodDiaryComponentWidget(
              calories: '100',
              addFoodAction: (foodId, calories, image, foodTitle, ingredients,
                  minutes, servings, isPhotoUploaded) async {
                context.pushNamed(
                  FoodDiarySaveAsAMealWidget.routeName,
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
                    'isPhotoUploaded': serializeParam(
                      isPhotoUploaded,
                      ParamType.bool,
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
              addFromEmptyListAction: () async {
                context.pushNamed(
                  FoodDiarySelectFoodWidget.routeName,
                  extra: <String, dynamic>{
                    '__transition_info__': TransitionInfo(
                      hasTransition: true,
                      transitionType: PageTransitionType.leftToRight,
                      duration: Duration(milliseconds: 300),
                    ),
                  },
                );
              },
              header: () => FoodDiaryHeaderWidget(
                title: 'AI Analysis',
                desc: 'Your meals look great this week. Well done!',
                onBack: () async {
                  context.safePop();
                },
                onRight: () async {
                  await showModalBottomSheet(
                    isScrollControlled: true,
                    backgroundColor: FlutterFlowTheme.of(context).bGBlur,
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
                              .FoodPreferencesBottomsheetWidget(
                            primaryButtonName: 'Update',
                            primaryButtonIsDisabled: false,
                            showPrimaryButton: true,
                            secondaryButtonName: 'Reset',
                            secondaryButtonIsDisabled: false,
                            buttonsWidth: 76.0,
                            buttonsHeight: 36.0,
                            buttonsFontSize: 14,
                            showSecondaryButton: true,
                            description: 'Add/Remove meals from your meal plan',
                            label: 'Filters',
                            categoryLabel1: 'FOOD DIARY VIEW',
                            categoryLabel2: 'ADDITIONAL OPTIONS',
                            dailyScheduleList:
                                FFAppState().foodDailyScheduleList,
                            primaryButtonAction: () async {
                              Navigator.pop(context);
                            },
                            secondaryButtonAction: () async {
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      );
                    },
                  ).then((value) => safeSetState(() {}));
                },
                onLeft: () async {
                  context.pushNamed(
                    FoodMetricsWidget.routeName,
                    extra: <String, dynamic>{
                      '__transition_info__': TransitionInfo(
                        hasTransition: true,
                        transitionType: PageTransitionType.leftToRight,
                        duration: Duration(milliseconds: 300),
                      ),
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

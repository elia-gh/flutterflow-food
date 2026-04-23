import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_diary_save_as_meal_component/food_diary_save_as_meal_component_widget.dart';
import '/index.dart';
import 'package:whitelableapp_components_library_zjscap/bottomsheet/food_bottomsheet/food_bottomsheet_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'food_diary_save_as_a_meal_model.dart';
export 'food_diary_save_as_a_meal_model.dart';

class FoodDiarySaveAsAMealWidget extends StatefulWidget {
  const FoodDiarySaveAsAMealWidget({
    super.key,
    int? foodId,
    this.calories,
    this.image,
    this.foodTitle,
    String? ingredients,
    String? minutes,
    String? servings,
    bool? isPhotoUploaded,
  })  : this.foodId = foodId ?? 937,
        this.ingredients = ingredients ?? 'Ingredients',
        this.minutes = minutes ?? 'Minutes',
        this.servings = servings ?? 'Servings',
        this.isPhotoUploaded = isPhotoUploaded ?? false;

  final int foodId;
  final String? calories;
  final String? image;
  final String? foodTitle;
  final String ingredients;
  final String minutes;
  final String servings;
  final bool isPhotoUploaded;

  static String routeName = 'FoodDiarySaveAsAMeal';
  static String routePath = '/foodDiarySaveAsAMeal';

  @override
  State<FoodDiarySaveAsAMealWidget> createState() =>
      _FoodDiarySaveAsAMealWidgetState();
}

class _FoodDiarySaveAsAMealWidgetState
    extends State<FoodDiarySaveAsAMealWidget> {
  late FoodDiarySaveAsAMealModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDiarySaveAsAMealModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        body: SafeArea(
          top: true,
          child: Builder(
            builder: (context) => wrapWithModel(
              model: _model.foodDiarySaveAsMealComponentModel,
              updateCallback: () => safeSetState(() {}),
              child: FoodDiarySaveAsMealComponentWidget(
                foodId: widget.foodId,
                calories: widget.calories,
                image: widget.image!,
                foodTitle: widget.foodTitle,
                ingredients: widget.ingredients,
                minutes: widget.minutes,
                servings: widget.servings,
                isPhotoUploaded: widget.isPhotoUploaded,
                addIngredientAction: () async {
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
                header: () => WhitelabelAIHeaderWidget(
                  description: 'Save as a meal',
                  title: 'AI Analysis',
                  firstRightButtonIcon: FaIcon(
                    FontAwesomeIcons.save,
                    color: FlutterFlowTheme.of(context).iconSecondary,
                    size: 16.0,
                  ),
                  isFirstRightButtonVisible: true,
                  isBackIconVisible: true,
                  onTapNavigateBack: () async {
                    context.safePop();
                  },
                  firstRightButtonAction: () async {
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
                              height: MediaQuery.sizeOf(context).height * 0.2,
                              child: whitelableapp_components_library_zjscap
                                  .FoodBottomsheetWidget(
                                labelText1: 'Done!',
                                labelText1FontColor: Color(0xFF363C51),
                                buttonIconLeft: FaIcon(
                                  FontAwesomeIcons.share,
                                  color:
                                      FlutterFlowTheme.of(context).iconPrimary,
                                  size: 20.0,
                                ),
                                buttonIconRight: Icon(
                                  FFIcons.kcircleXIcon,
                                  color:
                                      FlutterFlowTheme.of(context).iconPrimary,
                                  size: 20.0,
                                ),
                                labeltext1FonSize: 20.0,
                                labelText2:
                                    'Your recipe has been successfully saved!',
                                labelText2FontSize: 12.0,
                                labelText2FontColor:
                                    FlutterFlowTheme.of(context).secondaryText,
                                labeltext3:
                                    'Would you like to share it with others?',
                                labelText3FontColor:
                                    FlutterFlowTheme.of(context).textSecondary,
                                labelText3FontSize: 12.0,
                                onShare: () async {
                                  await Share.share(
                                    'New Meal!',
                                    sharePositionOrigin:
                                        getWidgetBoundingBox(context),
                                  );
                                },
                                onClose: () async {
                                  context.pushNamed(
                                    FoodDiaryWidget.routeName,
                                    extra: <String, dynamic>{
                                      '__transition_info__': TransitionInfo(
                                        hasTransition: true,
                                        transitionType:
                                            PageTransitionType.leftToRight,
                                        duration: Duration(milliseconds: 300),
                                      ),
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ).then((value) => safeSetState(() {}));
                  },
                  secondRightButtonAction: () async {},
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

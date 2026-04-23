import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_diary_add_recipe_component/food_diary_add_recipe_component_widget.dart';
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'food_diary_add_recipe_model.dart';
export 'food_diary_add_recipe_model.dart';

class FoodDiaryAddRecipeWidget extends StatefulWidget {
  const FoodDiaryAddRecipeWidget({
    super.key,
    int? foodId,
    required this.calories,
    this.image,
    this.foodTitle,
    String? ingredients,
    String? minutes,
    String? servings,
  })  : this.foodId = foodId ?? 937,
        this.ingredients = ingredients ?? 'Ingredients',
        this.minutes = minutes ?? 'Minutes',
        this.servings = servings ?? 'Servings';

  final int foodId;
  final String? calories;
  final String? image;
  final String? foodTitle;
  final String ingredients;
  final String minutes;
  final String servings;

  static String routeName = 'FoodDiaryAddRecipe';
  static String routePath = '/foodDiaryAddRecipe';

  @override
  State<FoodDiaryAddRecipeWidget> createState() =>
      _FoodDiaryAddRecipeWidgetState();
}

class _FoodDiaryAddRecipeWidgetState extends State<FoodDiaryAddRecipeWidget> {
  late FoodDiaryAddRecipeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDiaryAddRecipeModel());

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
          child: wrapWithModel(
            model: _model.foodDiaryAddRecipeComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodDiaryAddRecipeComponentWidget(
              foodId: widget.foodId,
              calories: widget.calories,
              image: widget.image,
              foodTitle: widget.foodTitle,
              ingredients: widget.ingredients,
              minutes: widget.minutes,
              servings: widget.servings,
              header: () => WhitelabelAIHeaderWidget(
                description: 'Add this food',
                title: 'AI Analysis',
                firstRightButtonIcon: Icon(
                  Icons.add,
                  color: FlutterFlowTheme.of(context).iconSecondary,
                  size: 16.0,
                ),
                isFirstRightButtonVisible: true,
                onTapNavigateBack: () async {
                  context.safePop();
                },
                firstRightButtonAction: () async {
                  context.pushNamed(
                    FoodDiaryWidget.routeName,
                    extra: <String, dynamic>{
                      '__transition_info__': TransitionInfo(
                        hasTransition: true,
                        transitionType: PageTransitionType.leftToRight,
                        duration: Duration(milliseconds: 300),
                      ),
                    },
                  );
                },
                secondRightButtonAction: () async {},
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_recipe_single_item_detail_component/food_recipe_single_item_detail_component_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'food_recipe_single_item_detail_model.dart';
export 'food_recipe_single_item_detail_model.dart';

class FoodRecipeSingleItemDetailWidget extends StatefulWidget {
  const FoodRecipeSingleItemDetailWidget({
    super.key,
    this.recipeId,
  });

  final int? recipeId;

  static String routeName = 'FoodRecipeSingleItemDetail';
  static String routePath = '/foodRecipeSingleItemDetail';

  @override
  State<FoodRecipeSingleItemDetailWidget> createState() =>
      _FoodRecipeSingleItemDetailWidgetState();
}

class _FoodRecipeSingleItemDetailWidgetState
    extends State<FoodRecipeSingleItemDetailWidget> {
  late FoodRecipeSingleItemDetailModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodRecipeSingleItemDetailModel());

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
        backgroundColor: Color(0xFFDAE5ED),
        body: SafeArea(
          top: true,
          child: wrapWithModel(
            model: _model.foodRecipeSingleItemDetailComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodRecipeSingleItemDetailComponentWidget(
              recipeId: widget.recipeId!,
              header: () => WhitelabelAIHeaderWidget(
                description:
                    'This is an excellent choice! You can eat often, every day.',
                title: 'Precision Nutrition AI',
                isBackIconVisible: true,
                onTapNavigateBack: () async {
                  context.pushNamed(
                    FoodRecipesListWidget.routeName,
                    extra: <String, dynamic>{
                      '__transition_info__': TransitionInfo(
                        hasTransition: true,
                        transitionType: PageTransitionType.leftToRight,
                        duration: Duration(milliseconds: 300),
                      ),
                    },
                  );
                },
                firstRightButtonAction: () async {},
                secondRightButtonAction: () async {},
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_single_item_detail_component/food_single_item_detail_component_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'food_single_item_detail_model.dart';
export 'food_single_item_detail_model.dart';

class FoodSingleItemDetailWidget extends StatefulWidget {
  const FoodSingleItemDetailWidget({
    super.key,
    required this.foodId,
    required this.calories,
    required this.carbsContent,
    this.fatContent,
    this.proteinContent,
    this.vitaminsContent,
    this.mineralContent,
    required this.isFavorite,
  });

  final int? foodId;
  final String? calories;
  final dynamic carbsContent;
  final dynamic fatContent;
  final dynamic proteinContent;
  final dynamic vitaminsContent;
  final dynamic mineralContent;
  final bool? isFavorite;

  static String routeName = 'FoodSingleItemDetail';
  static String routePath = '/foodSingleItemDetail';

  @override
  State<FoodSingleItemDetailWidget> createState() =>
      _FoodSingleItemDetailWidgetState();
}

class _FoodSingleItemDetailWidgetState
    extends State<FoodSingleItemDetailWidget> {
  late FoodSingleItemDetailModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodSingleItemDetailModel());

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
            model: _model.foodSingleItemDetailComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodSingleItemDetailComponentWidget(
              foodId: widget.foodId!,
              calories: widget.calories!,
              isFavorite: widget.isFavorite!,
              carbsContent: widget.carbsContent!,
              mineralContent: widget.mineralContent!,
              fatContent: widget.fatContent!,
              proteinContent: widget.proteinContent!,
              vitaminsContent: widget.vitaminsContent!,
              foodRecipeListRedirectionAction: () async {
                context.pushNamed(
                  FoodRecipesListWidget.routeName,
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
                description: 'Food List',
                title: 'Precision Nutrition AI',
                isBackIconVisible: true,
                onTapNavigateBack: () async {
                  context.pushNamed(
                    FoodListWidget.routeName,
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

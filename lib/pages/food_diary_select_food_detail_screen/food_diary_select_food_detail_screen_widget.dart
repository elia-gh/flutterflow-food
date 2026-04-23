import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_diary_select_food_details_component/food_diary_select_food_details_component_widget.dart';
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'food_diary_select_food_detail_screen_model.dart';
export 'food_diary_select_food_detail_screen_model.dart';

class FoodDiarySelectFoodDetailScreenWidget extends StatefulWidget {
  const FoodDiarySelectFoodDetailScreenWidget({
    super.key,
    required this.foodId,
    required this.calories,
    required this.carbsContent,
    this.fatContent,
    this.proteinContent,
    this.vitaminsContent,
    this.mineralContent,
    this.image,
    this.foodTitle,
  });

  final int? foodId;
  final String? calories;
  final dynamic carbsContent;
  final dynamic fatContent;
  final dynamic proteinContent;
  final dynamic vitaminsContent;
  final dynamic mineralContent;
  final String? image;
  final String? foodTitle;

  static String routeName = 'FoodDiarySelectFoodDetailScreen';
  static String routePath = '/foodDiarySelectFoodDetailScreen';

  @override
  State<FoodDiarySelectFoodDetailScreenWidget> createState() =>
      _FoodDiarySelectFoodDetailScreenWidgetState();
}

class _FoodDiarySelectFoodDetailScreenWidgetState
    extends State<FoodDiarySelectFoodDetailScreenWidget> {
  late FoodDiarySelectFoodDetailScreenModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDiarySelectFoodDetailScreenModel());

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
            model: _model.foodDiarySelectFoodDetailsComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodDiarySelectFoodDetailsComponentWidget(
              foodId: widget.foodId!,
              calories: widget.calories,
              image: widget.image,
              foodTitle: widget.foodTitle,
              carbsContent: widget.carbsContent,
              fatContent: widget.fatContent,
              proteinContent: widget.proteinContent,
              vitaminsContent: widget.vitaminsContent,
              mineralContent: widget.mineralContent,
              header: () => WhitelabelAIHeaderWidget(
                description: 'Add this food',
                title: 'AI Analysis',
                isBackIconVisible: true,
                firstRightButtonIcon: Icon(
                  Icons.add,
                  color: FlutterFlowTheme.of(context).iconSecondary,
                  size: 16.0,
                ),
                isFirstRightButtonVisible: true,
                onTapNavigateBack: () async {},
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

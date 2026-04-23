import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_preparation_single_item_detail_component/food_preparation_single_item_detail_component_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'food_preparation_single_item_detail_model.dart';
export 'food_preparation_single_item_detail_model.dart';

class FoodPreparationSingleItemDetailWidget extends StatefulWidget {
  const FoodPreparationSingleItemDetailWidget({
    super.key,
    required this.prepData,
  });

  final dynamic prepData;

  static String routeName = 'FoodPreparationSingleItemDetail';
  static String routePath = '/foodPreparationSingleItemDetail';

  @override
  State<FoodPreparationSingleItemDetailWidget> createState() =>
      _FoodPreparationSingleItemDetailWidgetState();
}

class _FoodPreparationSingleItemDetailWidgetState
    extends State<FoodPreparationSingleItemDetailWidget> {
  late FoodPreparationSingleItemDetailModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodPreparationSingleItemDetailModel());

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
            model: _model.foodPreparationSingleItemDetailComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodPreparationSingleItemDetailComponentWidget(
              parameter1: getJsonField(
                widget.prepData,
                r'''$.title''',
              ),
              parameter2: getJsonField(
                widget.prepData,
                r'''$.user_importance_val''',
              ),
              parameter3: getJsonField(
                widget.prepData,
                r'''$.user_importance_text''',
              ),
              parameter4: getJsonField(
                widget.prepData,
                r'''$.image''',
              ),
              parameter5: functions.convertStringToArray(getJsonField(
                widget.prepData,
                r'''$.common_foods''',
              ).toString())!,
              parameter6: getJsonField(
                widget.prepData,
                r'''$.description''',
              ),
              parameter7: getJsonField(
                widget.prepData,
                r'''$.tip1''',
              ),
              parameter8: getJsonField(
                widget.prepData,
                r'''$.warning1''',
              ),
              parameter9: getJsonField(
                widget.prepData,
                r'''$.whytext''',
              ),
              header: () => WhitelabelAIHeaderWidget(
                description:
                    'This is an excellent choice! You can eat often, every day.',
                title: 'Precision Nutrition AI',
                isBackIconVisible: true,
                onTapNavigateBack: () async {
                  context.safePop();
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

import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_preparation_component/food_preparation_component_widget.dart';
import 'package:flutter/material.dart';
import 'food_preparation_model.dart';
export 'food_preparation_model.dart';

class FoodPreparationWidget extends StatefulWidget {
  const FoodPreparationWidget({super.key});

  static String routeName = 'FoodPreparation';
  static String routePath = '/foodPreparation';

  @override
  State<FoodPreparationWidget> createState() => _FoodPreparationWidgetState();
}

class _FoodPreparationWidgetState extends State<FoodPreparationWidget> {
  late FoodPreparationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodPreparationModel());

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
            model: _model.foodPreparationComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodPreparationComponentWidget(
              foodPreparationCardAction: (prepData) async {},
              header: () => WhitelabelAIHeaderWidget(
                description: 'Food Preparation',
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

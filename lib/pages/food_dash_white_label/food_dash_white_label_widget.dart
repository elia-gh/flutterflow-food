import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_dashboard_component/food_dashboard_component_widget.dart';
import 'package:flutter/material.dart';
import 'food_dash_white_label_model.dart';
export 'food_dash_white_label_model.dart';

class FoodDashWhiteLabelWidget extends StatefulWidget {
  const FoodDashWhiteLabelWidget({super.key});

  static String routeName = 'FoodDashWhiteLabel';
  static String routePath = '/foodDashWhiteLabel';

  @override
  State<FoodDashWhiteLabelWidget> createState() =>
      _FoodDashWhiteLabelWidgetState();
}

class _FoodDashWhiteLabelWidgetState extends State<FoodDashWhiteLabelWidget> {
  late FoodDashWhiteLabelModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDashWhiteLabelModel());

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
            model: _model.foodDashboardComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodDashboardComponentWidget(
              header: () => WhitelabelAIHeaderWidget(
                description:
                    'No entries in your food diary today, Alex - update it now!',
                title: 'Precision Nutrition AI',
                isBackIconVisible: false,
                onTapNavigateBack: () async {},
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

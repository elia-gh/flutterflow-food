import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_chrono_component/food_chrono_component_widget.dart';
import 'package:flutter/material.dart';
import 'food_chrono_model.dart';
export 'food_chrono_model.dart';

class FoodChronoWidget extends StatefulWidget {
  const FoodChronoWidget({super.key});

  static String routeName = 'FoodChrono';
  static String routePath = '/foodChrono';

  @override
  State<FoodChronoWidget> createState() => _FoodChronoWidgetState();
}

class _FoodChronoWidgetState extends State<FoodChronoWidget> {
  late FoodChronoModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodChronoModel());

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
            model: _model.foodChronoComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodChronoComponentWidget(
              header: () => WhitelabelAIHeaderWidget(
                description: 'Right now is a good time to...',
                title: 'Chronobiology AI',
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

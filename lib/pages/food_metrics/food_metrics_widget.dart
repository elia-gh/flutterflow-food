import '/components/food_metrics_header/food_metrics_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_metrics_component/food_metrics_component_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'food_metrics_model.dart';
export 'food_metrics_model.dart';

class FoodMetricsWidget extends StatefulWidget {
  const FoodMetricsWidget({super.key});

  static String routeName = 'FoodMetrics';
  static String routePath = '/foodMetrics';

  @override
  State<FoodMetricsWidget> createState() => _FoodMetricsWidgetState();
}

class _FoodMetricsWidgetState extends State<FoodMetricsWidget> {
  late FoodMetricsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodMetricsModel());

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
            model: _model.foodMetricsComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodMetricsComponentWidget(
              micronutrientsUsefulTipsRedirectionAction: () async {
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
              header: () => FoodMetricsHeaderWidget(
                title: 'Precision Nutrition AI',
                desc:
                    'This is an excellent choice! You can eat often, every day.',
                onBack: () async {
                  context.safePop();
                },
                onRight: () async {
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
                onLeft: () async {},
              ),
            ),
          ),
        ),
      ),
    );
  }
}

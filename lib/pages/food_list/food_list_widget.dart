import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_list_component/food_list_component_widget.dart';
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'food_list_model.dart';
export 'food_list_model.dart';

class FoodListWidget extends StatefulWidget {
  const FoodListWidget({super.key});

  static String routeName = 'FoodList';
  static String routePath = '/foodList';

  @override
  State<FoodListWidget> createState() => _FoodListWidgetState();
}

class _FoodListWidgetState extends State<FoodListWidget> {
  late FoodListModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodListModel());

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
            model: _model.foodListComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodListComponentWidget(
              trueStatus: _model.trueStatus,
              foodRowOnTapAction: (foodId,
                  calories,
                  carbsContent,
                  fatContent,
                  proteinContent,
                  vitaminsContent,
                  mineralContent,
                  isFavorite) async {
                context.pushNamed(
                  FoodSingleItemDetailWidget.routeName,
                  queryParameters: {
                    'foodId': serializeParam(
                      foodId,
                      ParamType.int,
                    ),
                    'calories': serializeParam(
                      calories,
                      ParamType.String,
                    ),
                    'carbsContent': serializeParam(
                      carbsContent,
                      ParamType.JSON,
                    ),
                    'fatContent': serializeParam(
                      fatContent,
                      ParamType.JSON,
                    ),
                    'proteinContent': serializeParam(
                      proteinContent,
                      ParamType.JSON,
                    ),
                    'vitaminsContent': serializeParam(
                      vitaminsContent,
                      ParamType.JSON,
                    ),
                    'mineralContent': serializeParam(
                      mineralContent,
                      ParamType.JSON,
                    ),
                    'isFavorite': serializeParam(
                      isFavorite,
                      ParamType.bool,
                    ),
                  }.withoutNulls,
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
                description: 'Food List',
                title: 'AI Analysis',
                isBackIconVisible: true,
                firstRightButtonIcon: Icon(
                  Icons.search_sharp,
                  color: FlutterFlowTheme.of(context).iconSecondary,
                  size: 16.0,
                ),
                secondRightButtonIcon: Icon(
                  Icons.filter_list,
                  color: FlutterFlowTheme.of(context).iconSecondary,
                  size: 16.0,
                ),
                isFirstRightButtonVisible: true,
                isSecondRightButtonVisible: true,
                onTapNavigateBack: () async {
                  context.safePop();
                },
                firstRightButtonAction: () async {
                  await showDialog(
                    context: context,
                    builder: (alertDialogContext) {
                      return AlertDialog(
                        title: Text('Alert'),
                        content: Text('No UI yet'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(alertDialogContext),
                            child: Text('Ok'),
                          ),
                        ],
                      );
                    },
                  );
                },
                secondRightButtonAction: () async {
                  await showDialog(
                    context: context,
                    builder: (alertDialogContext) {
                      return AlertDialog(
                        title: Text('Alert'),
                        content: Text('No UI yet'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(alertDialogContext),
                            child: Text('Ok'),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_guide_list_component/food_guide_list_component_widget.dart';
import 'package:flutter/material.dart';
import 'food_guide_list_model.dart';
export 'food_guide_list_model.dart';

class FoodGuideListWidget extends StatefulWidget {
  const FoodGuideListWidget({super.key});

  static String routeName = 'FoodGuideList';
  static String routePath = '/foodGuideList';

  @override
  State<FoodGuideListWidget> createState() => _FoodGuideListWidgetState();
}

class _FoodGuideListWidgetState extends State<FoodGuideListWidget> {
  late FoodGuideListModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodGuideListModel());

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
            model: _model.foodGuideListComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodGuideListComponentWidget(
              isFavorited: _model.isFoodFavorited,
              foodGuideDetailsAction:
                  (image, title, description, tips) async {},
              header: () => WhitelabelAIHeaderWidget(
                description: 'Food overview guide',
                title: 'AI Analysis',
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

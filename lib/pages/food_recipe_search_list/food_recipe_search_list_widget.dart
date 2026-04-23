import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_recipe_search_list_component/food_recipe_search_list_component_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'food_recipe_search_list_model.dart';
export 'food_recipe_search_list_model.dart';

class FoodRecipeSearchListWidget extends StatefulWidget {
  const FoodRecipeSearchListWidget({
    super.key,
    String? query,
    String? headerLabel,
  })  : this.query = query ?? '\tsearchInput',
        this.headerLabel = headerLabel ?? 'RECENT SEARCHES';

  final String query;
  final String headerLabel;

  static String routeName = 'FoodRecipeSearchList';
  static String routePath = '/foodRecipeSearchList';

  @override
  State<FoodRecipeSearchListWidget> createState() =>
      _FoodRecipeSearchListWidgetState();
}

class _FoodRecipeSearchListWidgetState
    extends State<FoodRecipeSearchListWidget> {
  late FoodRecipeSearchListModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodRecipeSearchListModel());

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
            model: _model.foodRecipeSearchListComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodRecipeSearchListComponentWidget(
              headerLabel: widget.headerLabel,
              onTapCancelAction: () async {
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
            ),
          ),
        ),
      ),
    );
  }
}

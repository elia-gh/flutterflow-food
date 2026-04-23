import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_shopping_basket_component/food_shopping_basket_component_widget.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'food_shopping_basket_model.dart';
export 'food_shopping_basket_model.dart';

class FoodShoppingBasketWidget extends StatefulWidget {
  const FoodShoppingBasketWidget({super.key});

  static String routeName = 'FoodShoppingBasket';
  static String routePath = '/foodShoppingBasket';

  @override
  State<FoodShoppingBasketWidget> createState() =>
      _FoodShoppingBasketWidgetState();
}

class _FoodShoppingBasketWidgetState extends State<FoodShoppingBasketWidget> {
  late FoodShoppingBasketModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodShoppingBasketModel());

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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: wrapWithModel(
            model: _model.foodShoppingBasketComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodShoppingBasketComponentWidget(
              header: () => WhitelabelAIHeaderWidget(
                description: 'Shopping List',
                title: 'Nutrition AI',
                isBackIconVisible: true,
                firstRightButtonIcon: Icon(
                  Icons.filter_list,
                  color: FlutterFlowTheme.of(context).iconPrimary,
                  size: 16.0,
                ),
                secondRightButtonIcon: FaIcon(
                  FontAwesomeIcons.plus,
                  color: FlutterFlowTheme.of(context).iconPrimary,
                  size: 16.0,
                ),
                isFirstRightButtonVisible: true,
                isSecondRightButtonVisible: true,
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

import '/components/whitelabel_a_i_header/whitelabel_a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_guide_single_item_details_component/food_guide_single_item_details_component_widget.dart';
import 'package:flutter/material.dart';
import 'food_guide_single_item_details_model.dart';
export 'food_guide_single_item_details_model.dart';

class FoodGuideSingleItemDetailsWidget extends StatefulWidget {
  const FoodGuideSingleItemDetailsWidget({
    super.key,
    this.image,
    this.title,
    this.description,
    this.tips,
  });

  final String? image;
  final String? title;
  final String? description;
  final List<String>? tips;

  static String routeName = 'FoodGuideSingleItemDetails';
  static String routePath = '/foodGuideSingleItemDetails';

  @override
  State<FoodGuideSingleItemDetailsWidget> createState() =>
      _FoodGuideSingleItemDetailsWidgetState();
}

class _FoodGuideSingleItemDetailsWidgetState
    extends State<FoodGuideSingleItemDetailsWidget> {
  late FoodGuideSingleItemDetailsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodGuideSingleItemDetailsModel());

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
            model: _model.foodGuideSingleItemDetailsComponentModel,
            updateCallback: () => safeSetState(() {}),
            child: FoodGuideSingleItemDetailsComponentWidget(
              title: widget.title,
              image: valueOrDefault<String>(
                widget.image,
                'https://image-resizer.shae.ai/ph360/food/guide/VegetablesInGeneral.jpg',
              ),
              description: valueOrDefault<String>(
                widget.description,
                'description',
              ),
              tips: widget.tips,
              header: () => WhitelabelAIHeaderWidget(
                description: 'About these foods',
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

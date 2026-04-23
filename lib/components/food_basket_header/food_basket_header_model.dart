import '/flutter_flow/flutter_flow_util.dart';
import 'food_basket_header_widget.dart' show FoodBasketHeaderWidget;
import 'package:whitelableapp_components_library_zjscap/buttons/icon_button/icon_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:flutter/material.dart';

class FoodBasketHeaderModel extends FlutterFlowModel<FoodBasketHeaderWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for back_button.
  late whitelableapp_components_library_zjscap.IconButtonModel backButtonModel;
  // Model for onleft_button.
  late whitelableapp_components_library_zjscap.IconButtonModel
      onleftButtonModel;
  // Model for onright_button.
  late whitelableapp_components_library_zjscap.IconButtonModel
      onrightButtonModel;

  @override
  void initState(BuildContext context) {
    backButtonModel = whitelableapp_components_library_zjscap_util.createModel(
        context,
        () => whitelableapp_components_library_zjscap.IconButtonModel());
    onleftButtonModel =
        whitelableapp_components_library_zjscap_util.createModel(context,
            () => whitelableapp_components_library_zjscap.IconButtonModel());
    onrightButtonModel =
        whitelableapp_components_library_zjscap_util.createModel(context,
            () => whitelableapp_components_library_zjscap.IconButtonModel());
  }

  @override
  void dispose() {
    backButtonModel.dispose();
    onleftButtonModel.dispose();
    onrightButtonModel.dispose();
  }
}

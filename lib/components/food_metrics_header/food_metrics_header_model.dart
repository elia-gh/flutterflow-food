import '/flutter_flow/flutter_flow_util.dart';
import 'food_metrics_header_widget.dart' show FoodMetricsHeaderWidget;
import 'package:whitelableapp_components_library_zjscap/buttons/icon_button/icon_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:flutter/material.dart';

class FoodMetricsHeaderModel extends FlutterFlowModel<FoodMetricsHeaderWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for back_button.
  late whitelableapp_components_library_zjscap.IconButtonModel backButtonModel;
  // Model for right_button.
  late whitelableapp_components_library_zjscap.IconButtonModel rightButtonModel;

  @override
  void initState(BuildContext context) {
    backButtonModel = whitelableapp_components_library_zjscap_util.createModel(
        context,
        () => whitelableapp_components_library_zjscap.IconButtonModel());
    rightButtonModel = whitelableapp_components_library_zjscap_util.createModel(
        context,
        () => whitelableapp_components_library_zjscap.IconButtonModel());
  }

  @override
  void dispose() {
    backButtonModel.dispose();
    rightButtonModel.dispose();
  }
}

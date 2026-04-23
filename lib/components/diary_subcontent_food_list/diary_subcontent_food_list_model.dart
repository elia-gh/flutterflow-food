import '/flutter_flow/flutter_flow_util.dart';
import 'diary_subcontent_food_list_widget.dart'
    show DiarySubcontentFoodListWidget;
import 'package:whitelableapp_components_library_zjscap/buttons/icon_button/icon_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:flutter/material.dart';

class DiarySubcontentFoodListModel
    extends FlutterFlowModel<DiarySubcontentFoodListWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for icon_button component.
  late whitelableapp_components_library_zjscap.IconButtonModel iconButtonModel;

  @override
  void initState(BuildContext context) {
    iconButtonModel = whitelableapp_components_library_zjscap_util.createModel(
        context,
        () => whitelableapp_components_library_zjscap.IconButtonModel());
  }

  @override
  void dispose() {
    iconButtonModel.dispose();
  }
}

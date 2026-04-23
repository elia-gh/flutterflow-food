import '/flutter_flow/flutter_flow_util.dart';
import 'package:whitelableapp_components_library_zjscap/buttons/button/primary_button/primary_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'single_slider_bottomsheet_widget.dart'
    show SingleSliderBottomsheetWidget;
import 'package:flutter/material.dart';

class SingleSliderBottomsheetModel
    extends FlutterFlowModel<SingleSliderBottomsheetWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Primary_button component.
  late whitelableapp_components_library_zjscap.PrimaryButtonModel
      primaryButtonModel;

  @override
  void initState(BuildContext context) {
    primaryButtonModel =
        whitelableapp_components_library_zjscap_util.createModel(context,
            () => whitelableapp_components_library_zjscap.PrimaryButtonModel());
  }

  @override
  void dispose() {
    primaryButtonModel.dispose();
  }
}

import '/flutter_flow/flutter_flow_util.dart';
import 'multiple_slider_bottomsheet_widget.dart'
    show MultipleSliderBottomsheetWidget;
import 'package:whitelableapp_components_library_zjscap/buttons/button/primary_button/primary_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/buttons/button/secondary_button/secondary_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:flutter/material.dart';

class MultipleSliderBottomsheetModel
    extends FlutterFlowModel<MultipleSliderBottomsheetWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Secondary_button component.
  late whitelableapp_components_library_zjscap.SecondaryButtonModel
      secondaryButtonModel;
  // Model for Primary_button component.
  late whitelableapp_components_library_zjscap.PrimaryButtonModel
      primaryButtonModel;

  @override
  void initState(BuildContext context) {
    secondaryButtonModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () =>
                whitelableapp_components_library_zjscap.SecondaryButtonModel());
    primaryButtonModel =
        whitelableapp_components_library_zjscap_util.createModel(context,
            () => whitelableapp_components_library_zjscap.PrimaryButtonModel());
  }

  @override
  void dispose() {
    secondaryButtonModel.dispose();
    primaryButtonModel.dispose();
  }
}

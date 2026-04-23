import '/flutter_flow/flutter_flow_util.dart';
import 'diary_subcontent_header_widget.dart' show DiarySubcontentHeaderWidget;
import 'package:whitelableapp_components_library_zjscap/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/buttons/icon_button/icon_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:flutter/material.dart';

class DiarySubcontentHeaderModel
    extends FlutterFlowModel<DiarySubcontentHeaderWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for icon_button component.
  late whitelableapp_components_library_zjscap.IconButtonModel iconButtonModel;
  // Model for Secondary_button_round component.
  late whitelableapp_components_library_zjscap.SecondaryButtonRoundModel
      secondaryButtonRoundModel;

  @override
  void initState(BuildContext context) {
    iconButtonModel = whitelableapp_components_library_zjscap_util.createModel(
        context,
        () => whitelableapp_components_library_zjscap.IconButtonModel());
    secondaryButtonRoundModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SecondaryButtonRoundModel());
  }

  @override
  void dispose() {
    iconButtonModel.dispose();
    secondaryButtonRoundModel.dispose();
  }
}

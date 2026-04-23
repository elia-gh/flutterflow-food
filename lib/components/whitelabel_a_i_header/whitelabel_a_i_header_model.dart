import '/components/a_i_header/a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:whitelableapp_components_library_zjscap/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'whitelabel_a_i_header_widget.dart' show WhitelabelAIHeaderWidget;
import 'package:flutter/material.dart';

class WhitelabelAIHeaderModel
    extends FlutterFlowModel<WhitelabelAIHeaderWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Secondary_button_round component.
  late whitelableapp_components_library_zjscap.SecondaryButtonRoundModel
      secondaryButtonRoundModel1;
  // Model for AIHeader component.
  late AIHeaderModel aIHeaderModel;
  // Model for Secondary_button_round component.
  late whitelableapp_components_library_zjscap.SecondaryButtonRoundModel
      secondaryButtonRoundModel2;
  // Model for Secondary_button_round component.
  late whitelableapp_components_library_zjscap.SecondaryButtonRoundModel
      secondaryButtonRoundModel3;

  @override
  void initState(BuildContext context) {
    secondaryButtonRoundModel1 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SecondaryButtonRoundModel());
    aIHeaderModel = createModel(context, () => AIHeaderModel());
    secondaryButtonRoundModel2 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SecondaryButtonRoundModel());
    secondaryButtonRoundModel3 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SecondaryButtonRoundModel());
  }

  @override
  void dispose() {
    secondaryButtonRoundModel1.dispose();
    aIHeaderModel.dispose();
    secondaryButtonRoundModel2.dispose();
    secondaryButtonRoundModel3.dispose();
  }
}

import '/buttons/button_round/primary_button_round/primary_button_round_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/components/a_i_bubble_lottie_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'search_header_widget.dart' show SearchHeaderWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SearchHeaderModel extends FlutterFlowModel<SearchHeaderWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for leftButton.
  late IconButtonModel leftButtonModel;
  // Model for AI_bubble_lottie component.
  late AIBubbleLottieModel aIBubbleLottieModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for rightButton.
  late IconButtonModel rightButtonModel;
  // Model for rightButton2.
  late IconButtonModel rightButton2Model;
  // Model for gridViewButton.
  late IconButtonModel gridViewButtonModel;
  // Model for listViewButton.
  late IconButtonModel listViewButtonModel;
  // Model for Primary_button_round component.
  late PrimaryButtonRoundModel primaryButtonRoundModel;

  @override
  void initState(BuildContext context) {
    leftButtonModel = createModel(context, () => IconButtonModel());
    aIBubbleLottieModel = createModel(context, () => AIBubbleLottieModel());
    rightButtonModel = createModel(context, () => IconButtonModel());
    rightButton2Model = createModel(context, () => IconButtonModel());
    gridViewButtonModel = createModel(context, () => IconButtonModel());
    listViewButtonModel = createModel(context, () => IconButtonModel());
    primaryButtonRoundModel =
        createModel(context, () => PrimaryButtonRoundModel());
  }

  @override
  void dispose() {
    leftButtonModel.dispose();
    aIBubbleLottieModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();

    rightButtonModel.dispose();
    rightButton2Model.dispose();
    gridViewButtonModel.dispose();
    listViewButtonModel.dispose();
    primaryButtonRoundModel.dispose();
  }
}

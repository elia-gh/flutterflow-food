import '/buttons/button_round/primary_button_round/primary_button_round_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/components/a_i_bubble_lottie_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'a_i_general_header_widget.dart' show AIGeneralHeaderWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class AIGeneralHeaderModel extends FlutterFlowModel<AIGeneralHeaderWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for leftButton.
  late IconButtonModel leftButtonModel;
  // Model for AI_bubble_lottie component.
  late AIBubbleLottieModel aIBubbleLottieModel;
  // Model for centerButton.
  late IconButtonModel centerButtonModel;
  // Model for rightButton.
  late IconButtonModel rightButtonModel;
  // Model for gridViewButton.
  late IconButtonModel gridViewButtonModel;
  // Model for listViewButton.
  late IconButtonModel listViewButtonModel;
  // Model for BlueButton.
  late PrimaryButtonRoundModel blueButtonModel;

  @override
  void initState(BuildContext context) {
    leftButtonModel = createModel(context, () => IconButtonModel());
    aIBubbleLottieModel = createModel(context, () => AIBubbleLottieModel());
    centerButtonModel = createModel(context, () => IconButtonModel());
    rightButtonModel = createModel(context, () => IconButtonModel());
    gridViewButtonModel = createModel(context, () => IconButtonModel());
    listViewButtonModel = createModel(context, () => IconButtonModel());
    blueButtonModel = createModel(context, () => PrimaryButtonRoundModel());
  }

  @override
  void dispose() {
    leftButtonModel.dispose();
    aIBubbleLottieModel.dispose();
    centerButtonModel.dispose();
    rightButtonModel.dispose();
    gridViewButtonModel.dispose();
    listViewButtonModel.dispose();
    blueButtonModel.dispose();
  }
}

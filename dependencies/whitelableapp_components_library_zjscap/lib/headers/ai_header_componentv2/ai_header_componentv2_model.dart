import '/buttons/icon_button/icon_button_widget.dart';
import '/components/a_i_bubble_lottie_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'ai_header_componentv2_widget.dart' show AiHeaderComponentv2Widget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class AiHeaderComponentv2Model
    extends FlutterFlowModel<AiHeaderComponentv2Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for LeftButton.
  late IconButtonModel leftButtonModel;
  // Model for AI_bubble_lottie component.
  late AIBubbleLottieModel aIBubbleLottieModel;
  // Model for CenterButton.
  late IconButtonModel centerButtonModel;
  // Model for RightButton.
  late IconButtonModel rightButtonModel;
  // Model for ListButton.
  late IconButtonModel listButtonModel;
  // Model for GridButton.
  late IconButtonModel gridButtonModel;
  // Model for PlayButton.
  late IconButtonModel playButtonModel;

  @override
  void initState(BuildContext context) {
    leftButtonModel = createModel(context, () => IconButtonModel());
    aIBubbleLottieModel = createModel(context, () => AIBubbleLottieModel());
    centerButtonModel = createModel(context, () => IconButtonModel());
    rightButtonModel = createModel(context, () => IconButtonModel());
    listButtonModel = createModel(context, () => IconButtonModel());
    gridButtonModel = createModel(context, () => IconButtonModel());
    playButtonModel = createModel(context, () => IconButtonModel());
  }

  @override
  void dispose() {
    leftButtonModel.dispose();
    aIBubbleLottieModel.dispose();
    centerButtonModel.dispose();
    rightButtonModel.dispose();
    listButtonModel.dispose();
    gridButtonModel.dispose();
    playButtonModel.dispose();
  }
}

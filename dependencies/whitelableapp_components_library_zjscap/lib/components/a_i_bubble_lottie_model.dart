import '/components/sample_a_i_bubble_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'a_i_bubble_lottie_widget.dart' show AIBubbleLottieWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class AIBubbleLottieModel extends FlutterFlowModel<AIBubbleLottieWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for SampleAIBubble component.
  late SampleAIBubbleModel sampleAIBubbleModel;

  @override
  void initState(BuildContext context) {
    sampleAIBubbleModel = createModel(context, () => SampleAIBubbleModel());
  }

  @override
  void dispose() {
    sampleAIBubbleModel.dispose();
  }
}

import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'sample_a_i_bubble_model.dart';
export 'sample_a_i_bubble_model.dart';

class SampleAIBubbleWidget extends StatefulWidget {
  const SampleAIBubbleWidget({super.key});

  @override
  State<SampleAIBubbleWidget> createState() => _SampleAIBubbleWidgetState();
}

class _SampleAIBubbleWidgetState extends State<SampleAIBubbleWidget>
    with TickerProviderStateMixin {
  late SampleAIBubbleModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SampleAIBubbleModel());

    animationsMap.addAll({
      'imageOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(48.0),
        child: Image.asset(
          'packages/whitelableapp_components_library_zjscap/assets/images/orb_cropped_(1).gif',
          width: 44.0,
          height: 44.0,
          fit: BoxFit.contain,
          alignment: Alignment(0.0, 0.0),
        ),
      ).animateOnPageLoad(animationsMap['imageOnPageLoadAnimation']!),
    );
  }
}

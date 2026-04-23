import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'ai_bubble_medium_model.dart';
export 'ai_bubble_medium_model.dart';

class AiBubbleMediumWidget extends StatefulWidget {
  const AiBubbleMediumWidget({
    super.key,
    required this.width,
    required this.height,
  });

  final double? width;
  final double? height;

  @override
  State<AiBubbleMediumWidget> createState() => _AiBubbleMediumWidgetState();
}

class _AiBubbleMediumWidgetState extends State<AiBubbleMediumWidget>
    with TickerProviderStateMixin {
  late AiBubbleMediumModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AiBubbleMediumModel());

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
    return Builder(
      builder: (context) {
        if (Theme.of(context).brightness == Brightness.dark) {
          return Lottie.asset(
            'packages/whitelableapp_components_library_zjscap/assets/jsons/yellow_bubble_v003.json',
            width: widget!.width,
            height: widget!.height,
            fit: BoxFit.contain,
            animate: true,
          );
        } else {
          return Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(48.0),
                child: Image.asset(
                  'packages/whitelableapp_components_library_zjscap/assets/images/orb_cropped_(1).gif',
                  width: widget!.width,
                  height: widget!.height,
                  fit: BoxFit.contain,
                  alignment: Alignment(0.0, 0.0),
                ),
              ).animateOnPageLoad(animationsMap['imageOnPageLoadAnimation']!),
            ),
          );
        }
      },
    );
  }
}

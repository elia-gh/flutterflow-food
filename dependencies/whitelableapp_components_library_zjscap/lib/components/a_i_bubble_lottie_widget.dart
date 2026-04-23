import '/components/sample_a_i_bubble_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'a_i_bubble_lottie_model.dart';
export 'a_i_bubble_lottie_model.dart';

class AIBubbleLottieWidget extends StatefulWidget {
  const AIBubbleLottieWidget({
    super.key,
    this.lottieHeight,
    this.lottieWidth,
    bool? isAutoAnimate,
    bool? isAiBubbleWoman,
  })  : this.isAutoAnimate = isAutoAnimate ?? false,
        this.isAiBubbleWoman = isAiBubbleWoman ?? false;

  final double? lottieHeight;
  final double? lottieWidth;
  final bool isAutoAnimate;
  final bool isAiBubbleWoman;

  @override
  State<AIBubbleLottieWidget> createState() => _AIBubbleLottieWidgetState();
}

class _AIBubbleLottieWidgetState extends State<AIBubbleLottieWidget> {
  late AIBubbleLottieModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AIBubbleLottieModel());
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
          return Builder(
            builder: (context) {
              if (widget!.isAiBubbleWoman) {
                return Lottie.asset(
                  'packages/whitelableapp_components_library_zjscap/assets/jsons/yellow_bubble_woman_v003.json',
                  width: widget!.lottieWidth,
                  height: widget!.lottieHeight,
                  fit: BoxFit.contain,
                  animate: widget!.isAutoAnimate,
                );
              } else {
                return Lottie.asset(
                  'packages/whitelableapp_components_library_zjscap/assets/jsons/yellow_bubble_man_v003.json',
                  width: widget!.lottieWidth,
                  height: widget!.lottieHeight,
                  fit: BoxFit.contain,
                  animate: widget!.isAutoAnimate,
                );
              }
            },
          );
        } else {
          return wrapWithModel(
            model: _model.sampleAIBubbleModel,
            updateCallback: () => safeSetState(() {}),
            child: SampleAIBubbleWidget(),
          );
        }
      },
    );
  }
}

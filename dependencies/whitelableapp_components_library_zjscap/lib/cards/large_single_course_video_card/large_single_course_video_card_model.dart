import '/buttons/button_round/default_button_round_white/default_button_round_white_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/image_and_video_content/media_control_bar/media_control_bar_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'large_single_course_video_card_widget.dart'
    show LargeSingleCourseVideoCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LargeSingleCourseVideoCardModel
    extends FlutterFlowModel<LargeSingleCourseVideoCardWidget> {
  ///  Local state fields for this component.

  bool toggleAudioPlay = false;

  ///  State fields for stateful widgets in this component.

  // Model for default_button_round_white component.
  late DefaultButtonRoundWhiteModel defaultButtonRoundWhiteModel;
  // Model for media_control_bar component.
  late MediaControlBarModel mediaControlBarModel;

  @override
  void initState(BuildContext context) {
    defaultButtonRoundWhiteModel =
        createModel(context, () => DefaultButtonRoundWhiteModel());
    mediaControlBarModel = createModel(context, () => MediaControlBarModel());
  }

  @override
  void dispose() {
    defaultButtonRoundWhiteModel.dispose();
    mediaControlBarModel.dispose();
  }
}

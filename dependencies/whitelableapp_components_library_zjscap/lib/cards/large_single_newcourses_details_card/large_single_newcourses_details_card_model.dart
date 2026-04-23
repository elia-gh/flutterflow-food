import '/badges/dot_badge_dynamic_color/dot_badge_dynamic_color_widget.dart';
import '/buttons/button/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_audio_player.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/image_and_video_content/media_control_bar/media_control_bar_widget.dart';
import 'dart:ui';
import 'large_single_newcourses_details_card_widget.dart'
    show LargeSingleNewcoursesDetailsCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LargeSingleNewcoursesDetailsCardModel
    extends FlutterFlowModel<LargeSingleNewcoursesDetailsCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for media_control_bar component.
  late MediaControlBarModel mediaControlBarModel;
  // Model for dot_badge_dynamic_color component.
  late DotBadgeDynamicColorModel dotBadgeDynamicColorModel;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;

  @override
  void initState(BuildContext context) {
    mediaControlBarModel = createModel(context, () => MediaControlBarModel());
    dotBadgeDynamicColorModel =
        createModel(context, () => DotBadgeDynamicColorModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
  }

  @override
  void dispose() {
    mediaControlBarModel.dispose();
    dotBadgeDynamicColorModel.dispose();
    primaryButtonModel.dispose();
  }
}

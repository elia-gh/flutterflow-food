import '/buttons/icon_button/icon_button_widget.dart';
import '/cards/fitness/cardio_workout_list_card/cardio_workout_list_card_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import 'cardio_list_with_popup_widget.dart' show CardioListWithPopupWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CardioListWithPopupModel
    extends FlutterFlowModel<CardioListWithPopupWidget> {
  ///  Local state fields for this component.

  bool showPopUp = false;

  int work = 0;

  int rest = 0;

  ///  State fields for stateful widgets in this component.

  // Model for cardio_workout_list_card component.
  late CardioWorkoutListCardModel cardioWorkoutListCardModel;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel1;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel2;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel3;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel4;

  @override
  void initState(BuildContext context) {
    cardioWorkoutListCardModel =
        createModel(context, () => CardioWorkoutListCardModel());
    iconButtonModel1 = createModel(context, () => IconButtonModel());
    iconButtonModel2 = createModel(context, () => IconButtonModel());
    iconButtonModel3 = createModel(context, () => IconButtonModel());
    iconButtonModel4 = createModel(context, () => IconButtonModel());
  }

  @override
  void dispose() {
    cardioWorkoutListCardModel.dispose();
    iconButtonModel1.dispose();
    iconButtonModel2.dispose();
    iconButtonModel3.dispose();
    iconButtonModel4.dispose();
  }
}

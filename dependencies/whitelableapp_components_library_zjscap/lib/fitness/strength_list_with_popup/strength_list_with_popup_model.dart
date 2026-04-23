import '/buttons/icon_button/icon_button_widget.dart';
import '/cards/fitness/strength_workout_list_card/strength_workout_list_card_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import 'strength_list_with_popup_widget.dart' show StrengthListWithPopupWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StrengthListWithPopupModel
    extends FlutterFlowModel<StrengthListWithPopupWidget> {
  ///  Local state fields for this component.

  bool showPopUp = false;

  int work = 0;

  int rest = 0;

  int sets = 0;

  int weight = 0;

  ///  State fields for stateful widgets in this component.

  // Model for strength_workout_list_card component.
  late StrengthWorkoutListCardModel strengthWorkoutListCardModel;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel1;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel2;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel3;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel4;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel5;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel6;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel7;
  // Model for icon_button component.
  late IconButtonModel iconButtonModel8;

  @override
  void initState(BuildContext context) {
    strengthWorkoutListCardModel =
        createModel(context, () => StrengthWorkoutListCardModel());
    iconButtonModel1 = createModel(context, () => IconButtonModel());
    iconButtonModel2 = createModel(context, () => IconButtonModel());
    iconButtonModel3 = createModel(context, () => IconButtonModel());
    iconButtonModel4 = createModel(context, () => IconButtonModel());
    iconButtonModel5 = createModel(context, () => IconButtonModel());
    iconButtonModel6 = createModel(context, () => IconButtonModel());
    iconButtonModel7 = createModel(context, () => IconButtonModel());
    iconButtonModel8 = createModel(context, () => IconButtonModel());
  }

  @override
  void dispose() {
    strengthWorkoutListCardModel.dispose();
    iconButtonModel1.dispose();
    iconButtonModel2.dispose();
    iconButtonModel3.dispose();
    iconButtonModel4.dispose();
    iconButtonModel5.dispose();
    iconButtonModel6.dispose();
    iconButtonModel7.dispose();
    iconButtonModel8.dispose();
  }
}

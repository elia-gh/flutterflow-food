import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/headers/a_i_general_header/a_i_general_header_widget.dart';
import '/headers/ai_header_componentv2/ai_header_componentv2_widget.dart';
import '/headers/calendar_header/calendar_header_widget.dart';
import '/headers/general_text_header/general_text_header_widget.dart';
import '/headers/graph_header/graph_header_widget.dart';
import '/headers/popup_header/popup_header_widget.dart';
import '/headers/stepper_progress_header/stepper_progress_header_widget.dart';
import 'dart:ui';
import 'header_test_page_widget.dart' show HeaderTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class HeaderTestPageModel extends FlutterFlowModel<HeaderTestPageWidget> {
  ///  Local state fields for this page.

  int currentStep = 0;

  ///  State fields for stateful widgets in this page.

  // Model for graph_header component.
  late GraphHeaderModel graphHeaderModel;
  // Model for popup_header component.
  late PopupHeaderModel popupHeaderModel;
  // Model for general_text_header component.
  late GeneralTextHeaderModel generalTextHeaderModel;
  // Model for stepper_progress_header component.
  late StepperProgressHeaderModel stepperProgressHeaderModel;
  // Model for AI_general_header component.
  late AIGeneralHeaderModel aIGeneralHeaderModel1;
  // Model for AI_general_header component.
  late AIGeneralHeaderModel aIGeneralHeaderModel2;
  // Model for AI_general_header component.
  late AIGeneralHeaderModel aIGeneralHeaderModel3;
  // Model for AI_general_header component.
  late AIGeneralHeaderModel aIGeneralHeaderModel4;
  // Model for AI_general_header component.
  late AIGeneralHeaderModel aIGeneralHeaderModel5;
  // Model for calendar_header component.
  late CalendarHeaderModel calendarHeaderModel;
  // Model for AI_general_header component.
  late AIGeneralHeaderModel aIGeneralHeaderModel6;
  // Model for ai_header_componentv2 component.
  late AiHeaderComponentv2Model aiHeaderComponentv2Model;

  @override
  void initState(BuildContext context) {
    graphHeaderModel = createModel(context, () => GraphHeaderModel());
    popupHeaderModel = createModel(context, () => PopupHeaderModel());
    generalTextHeaderModel =
        createModel(context, () => GeneralTextHeaderModel());
    stepperProgressHeaderModel =
        createModel(context, () => StepperProgressHeaderModel());
    aIGeneralHeaderModel1 = createModel(context, () => AIGeneralHeaderModel());
    aIGeneralHeaderModel2 = createModel(context, () => AIGeneralHeaderModel());
    aIGeneralHeaderModel3 = createModel(context, () => AIGeneralHeaderModel());
    aIGeneralHeaderModel4 = createModel(context, () => AIGeneralHeaderModel());
    aIGeneralHeaderModel5 = createModel(context, () => AIGeneralHeaderModel());
    calendarHeaderModel = createModel(context, () => CalendarHeaderModel());
    aIGeneralHeaderModel6 = createModel(context, () => AIGeneralHeaderModel());
    aiHeaderComponentv2Model =
        createModel(context, () => AiHeaderComponentv2Model());
  }

  @override
  void dispose() {
    graphHeaderModel.dispose();
    popupHeaderModel.dispose();
    generalTextHeaderModel.dispose();
    stepperProgressHeaderModel.dispose();
    aIGeneralHeaderModel1.dispose();
    aIGeneralHeaderModel2.dispose();
    aIGeneralHeaderModel3.dispose();
    aIGeneralHeaderModel4.dispose();
    aIGeneralHeaderModel5.dispose();
    calendarHeaderModel.dispose();
    aIGeneralHeaderModel6.dispose();
    aiHeaderComponentv2Model.dispose();
  }
}

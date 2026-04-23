import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/inputs/custom_chips_selection_area/custom_chips_selection_area_widget.dart';
import '/inputs/custom_dropdown_selection/custom_dropdown_selection_widget.dart';
import '/inputs/custom_text_area/custom_text_area_widget.dart';
import '/inputs/custom_text_field/custom_text_field_widget.dart';
import 'dart:ui';
import 'input_fields_test_page_widget.dart' show InputFieldsTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class InputFieldsTestPageModel
    extends FlutterFlowModel<InputFieldsTestPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for CustomTextField component.
  late CustomTextFieldModel customTextFieldModel1;
  // Model for CustomTextField component.
  late CustomTextFieldModel customTextFieldModel2;
  // Model for CustomTextField component.
  late CustomTextFieldModel customTextFieldModel3;
  // Model for CustomTextArea component.
  late CustomTextAreaModel customTextAreaModel;
  // Model for CustomChipsSelectionArea component.
  late CustomChipsSelectionAreaModel customChipsSelectionAreaModel;
  // Model for CustomDropdownSelection component.
  late CustomDropdownSelectionModel customDropdownSelectionModel1;
  // Model for CustomDropdownSelection component.
  late CustomDropdownSelectionModel customDropdownSelectionModel2;
  // Model for CustomDropdownSelection component.
  late CustomDropdownSelectionModel customDropdownSelectionModel3;
  // Model for CustomDropdownSelection component.
  late CustomDropdownSelectionModel customDropdownSelectionModel4;

  @override
  void initState(BuildContext context) {
    customTextFieldModel1 = createModel(context, () => CustomTextFieldModel());
    customTextFieldModel2 = createModel(context, () => CustomTextFieldModel());
    customTextFieldModel3 = createModel(context, () => CustomTextFieldModel());
    customTextAreaModel = createModel(context, () => CustomTextAreaModel());
    customChipsSelectionAreaModel =
        createModel(context, () => CustomChipsSelectionAreaModel());
    customDropdownSelectionModel1 =
        createModel(context, () => CustomDropdownSelectionModel());
    customDropdownSelectionModel2 =
        createModel(context, () => CustomDropdownSelectionModel());
    customDropdownSelectionModel3 =
        createModel(context, () => CustomDropdownSelectionModel());
    customDropdownSelectionModel4 =
        createModel(context, () => CustomDropdownSelectionModel());
  }

  @override
  void dispose() {
    customTextFieldModel1.dispose();
    customTextFieldModel2.dispose();
    customTextFieldModel3.dispose();
    customTextAreaModel.dispose();
    customChipsSelectionAreaModel.dispose();
    customDropdownSelectionModel1.dispose();
    customDropdownSelectionModel2.dispose();
    customDropdownSelectionModel3.dispose();
    customDropdownSelectionModel4.dispose();
  }
}

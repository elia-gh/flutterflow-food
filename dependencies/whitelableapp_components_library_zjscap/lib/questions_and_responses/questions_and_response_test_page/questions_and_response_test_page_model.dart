import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/questions_and_responses/checkbox/checkbox_widget.dart';
import 'dart:ui';
import '/flutter_flow/random_data_util.dart' as random_data;
import 'questions_and_response_test_page_widget.dart'
    show QuestionsAndResponseTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class QuestionsAndResponseTestPageModel
    extends FlutterFlowModel<QuestionsAndResponseTestPageWidget> {
  ///  Local state fields for this page.

  List<String> group1 = [];
  void addToGroup1(String item) => group1.add(item);
  void removeFromGroup1(String item) => group1.remove(item);
  void removeAtIndexFromGroup1(int index) => group1.removeAt(index);
  void insertAtIndexInGroup1(int index, String item) =>
      group1.insert(index, item);
  void updateGroup1AtIndex(int index, Function(String) updateFn) =>
      group1[index] = updateFn(group1[index]);

  List<String> group2 = [];
  void addToGroup2(String item) => group2.add(item);
  void removeFromGroup2(String item) => group2.remove(item);
  void removeAtIndexFromGroup2(int index) => group2.removeAt(index);
  void insertAtIndexInGroup2(int index, String item) =>
      group2.insert(index, item);
  void updateGroup2AtIndex(int index, Function(String) updateFn) =>
      group2[index] = updateFn(group2[index]);

  List<String> group3 = [];
  void addToGroup3(String item) => group3.add(item);
  void removeFromGroup3(String item) => group3.remove(item);
  void removeAtIndexFromGroup3(int index) => group3.removeAt(index);
  void insertAtIndexInGroup3(int index, String item) =>
      group3.insert(index, item);
  void updateGroup3AtIndex(int index, Function(String) updateFn) =>
      group3[index] = updateFn(group3[index]);

  ///  State fields for stateful widgets in this page.

  // Model for checkbox component.
  late CheckboxModel checkboxModel1;
  // Model for checkbox component.
  late CheckboxModel checkboxModel2;
  // Model for checkbox component.
  late CheckboxModel checkboxModel3;
  // Model for checkbox component.
  late CheckboxModel checkboxModel4;
  // Model for checkbox component.
  late CheckboxModel checkboxModel5;
  // Model for checkbox component.
  late CheckboxModel checkboxModel6;
  // Model for checkbox component.
  late CheckboxModel checkboxModel7;
  // Model for checkbox component.
  late CheckboxModel checkboxModel8;

  @override
  void initState(BuildContext context) {
    checkboxModel1 = createModel(context, () => CheckboxModel());
    checkboxModel2 = createModel(context, () => CheckboxModel());
    checkboxModel3 = createModel(context, () => CheckboxModel());
    checkboxModel4 = createModel(context, () => CheckboxModel());
    checkboxModel5 = createModel(context, () => CheckboxModel());
    checkboxModel6 = createModel(context, () => CheckboxModel());
    checkboxModel7 = createModel(context, () => CheckboxModel());
    checkboxModel8 = createModel(context, () => CheckboxModel());
  }

  @override
  void dispose() {
    checkboxModel1.dispose();
    checkboxModel2.dispose();
    checkboxModel3.dispose();
    checkboxModel4.dispose();
    checkboxModel5.dispose();
    checkboxModel6.dispose();
    checkboxModel7.dispose();
    checkboxModel8.dispose();
  }
}

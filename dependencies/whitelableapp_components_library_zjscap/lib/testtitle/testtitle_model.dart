import '/cards/card_with_badge/card_with_badge_widget.dart';
import '/cards/media_card/media_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/inputs/calendar_field/calendar_field_widget.dart';
import '/inputs/dropdown/dropdown_widget.dart';
import '/inputs/text_field_password/text_field_password_widget.dart';
import '/inputs/textfield/textfield_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'testtitle_widget.dart' show TesttitleWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class TesttitleModel extends FlutterFlowModel<TesttitleWidget> {
  ///  Local state fields for this page.

  List<String> selection = ['1', '2', '3'];
  void addToSelection(String item) => selection.add(item);
  void removeFromSelection(String item) => selection.remove(item);
  void removeAtIndexFromSelection(int index) => selection.removeAt(index);
  void insertAtIndexInSelection(int index, String item) =>
      selection.insert(index, item);
  void updateSelectionAtIndex(int index, Function(String) updateFn) =>
      selection[index] = updateFn(selection[index]);

  String? htmlValue;

  List<String> test = [];
  void addToTest(String item) => test.add(item);
  void removeFromTest(String item) => test.remove(item);
  void removeAtIndexFromTest(int index) => test.removeAt(index);
  void insertAtIndexInTest(int index, String item) => test.insert(index, item);
  void updateTestAtIndex(int index, Function(String) updateFn) =>
      test[index] = updateFn(test[index]);

  String? selectedValue;

  ///  State fields for stateful widgets in this page.

  // Model for textfield component.
  late TextfieldModel textfieldModel;
  // Model for dropdown component.
  late DropdownModel dropdownModel;
  // Model for calendar_field component.
  late CalendarFieldModel calendarFieldModel;
  // Model for card_with_badge component.
  late CardWithBadgeModel cardWithBadgeModel;
  // Model for text_field_password component.
  late TextFieldPasswordModel textFieldPasswordModel;

  @override
  void initState(BuildContext context) {
    textfieldModel = createModel(context, () => TextfieldModel());
    dropdownModel = createModel(context, () => DropdownModel());
    calendarFieldModel = createModel(context, () => CalendarFieldModel());
    cardWithBadgeModel = createModel(context, () => CardWithBadgeModel());
    textFieldPasswordModel =
        createModel(context, () => TextFieldPasswordModel());
  }

  @override
  void dispose() {
    textfieldModel.dispose();
    dropdownModel.dispose();
    calendarFieldModel.dispose();
    cardWithBadgeModel.dispose();
    textFieldPasswordModel.dispose();
  }
}

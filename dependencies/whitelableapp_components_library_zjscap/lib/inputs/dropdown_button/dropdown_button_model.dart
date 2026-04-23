import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'dropdown_button_widget.dart' show DropdownButtonWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DropdownButtonModel extends FlutterFlowModel<DropdownButtonWidget> {
  ///  Local state fields for this component.

  List<String> list = ['v1', 'v2', 'v3'];
  void addToList(String item) => list.add(item);
  void removeFromList(String item) => list.remove(item);
  void removeAtIndexFromList(int index) => list.removeAt(index);
  void insertAtIndexInList(int index, String item) => list.insert(index, item);
  void updateListAtIndex(int index, Function(String) updateFn) =>
      list[index] = updateFn(list[index]);

  String? selectedValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

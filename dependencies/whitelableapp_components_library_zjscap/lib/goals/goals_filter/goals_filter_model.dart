import '/buttons/button_v2/button_v2_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import 'goals_filter_widget.dart' show GoalsFilterWidget;
import 'package:expandable/expandable.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class GoalsFilterModel extends FlutterFlowModel<GoalsFilterWidget> {
  ///  Local state fields for this component.

  String sortBy = 'mix';

  List<String> byStatus = ['all'];
  void addToByStatus(String item) => byStatus.add(item);
  void removeFromByStatus(String item) => byStatus.remove(item);
  void removeAtIndexFromByStatus(int index) => byStatus.removeAt(index);
  void insertAtIndexInByStatus(int index, String item) =>
      byStatus.insert(index, item);
  void updateByStatusAtIndex(int index, Function(String) updateFn) =>
      byStatus[index] = updateFn(byStatus[index]);

  ///  State fields for stateful widgets in this component.

  // Model for button_v2 component.
  late ButtonV2Model buttonV2Model;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController1;

  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // State field(s) for CompletedCheckbox widget.
  bool? completedCheckboxValue;
  // State field(s) for IncompletedCheckbox widget.
  bool? incompletedCheckboxValue;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController2;

  @override
  void initState(BuildContext context) {
    buttonV2Model = createModel(context, () => ButtonV2Model());
  }

  @override
  void dispose() {
    buttonV2Model.dispose();
    expandableExpandableController1.dispose();
    expandableExpandableController2.dispose();
  }
}

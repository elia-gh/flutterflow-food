import '/components/progress_bar/progress_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'macro_stats_card_widget.dart' show MacroStatsCardWidget;
import 'package:flutter/material.dart';

class MacroStatsCardModel extends FlutterFlowModel<MacroStatsCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for progressBar component.
  late ProgressBarModel progressBarModel1;
  // Model for progressBar component.
  late ProgressBarModel progressBarModel2;
  // Model for progressBar component.
  late ProgressBarModel progressBarModel3;

  @override
  void initState(BuildContext context) {
    progressBarModel1 = createModel(context, () => ProgressBarModel());
    progressBarModel2 = createModel(context, () => ProgressBarModel());
    progressBarModel3 = createModel(context, () => ProgressBarModel());
  }

  @override
  void dispose() {
    progressBarModel1.dispose();
    progressBarModel2.dispose();
    progressBarModel3.dispose();
  }
}

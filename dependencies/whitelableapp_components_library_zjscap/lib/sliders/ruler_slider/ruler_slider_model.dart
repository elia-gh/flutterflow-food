import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'ruler_slider_widget.dart' show RulerSliderWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RulerSliderModel extends FlutterFlowModel<RulerSliderWidget> {
  ///  Local state fields for this component.

  double? currentValue = 27.0;

  List<double> rulerValues = [
    14.0,
    15.0,
    16.0,
    17.0,
    18.0,
    19.0,
    20.0,
    21.0,
    22.0,
    23.0,
    24.0,
    25.0,
    26.0,
    27.0,
    28.0,
    29.0,
    30.0,
    31.0,
    32.0,
    33.0,
    34.0,
    35.0,
    36.0,
    37.0,
    38.0,
    39.0,
    40.0,
    41.0,
    42.0,
    43.0,
    44.0,
    45.0,
    46.0,
    47.0,
    48.0,
    49.0,
    50.0,
    51.0,
    52.0,
    53.0,
    54.0,
    55.0,
    56.0,
    57.0,
    58.0,
    59.0,
    60.0,
    61.0,
    62.0,
    63.0,
    64.0,
    65.0,
    66.0,
    67.0,
    68.0,
    69.0,
    70.0,
    71.0,
    72.0,
    73.0,
    74.0,
    75.0,
    76.0,
    77.0,
    78.0,
    79.0,
    80.0,
    81.0,
    82.0,
    83.0,
    84.0,
    85.0,
    86.0,
    87.0,
    88.0,
    89.0,
    90.0,
    91.0,
    92.0,
    93.0,
    94.0,
    95.0,
    96.0,
    97.0,
    98.0,
    99.0,
    100.0
  ];
  void addToRulerValues(double item) => rulerValues.add(item);
  void removeFromRulerValues(double item) => rulerValues.remove(item);
  void removeAtIndexFromRulerValues(int index) => rulerValues.removeAt(index);
  void insertAtIndexInRulerValues(int index, double item) =>
      rulerValues.insert(index, item);
  void updateRulerValuesAtIndex(int index, Function(double) updateFn) =>
      rulerValues[index] = updateFn(rulerValues[index]);

  ///  State fields for stateful widgets in this component.

  // Model for icon_button component.
  late IconButtonModel iconButtonModel;
  // State field(s) for Slider widget.
  double? sliderValue;

  @override
  void initState(BuildContext context) {
    iconButtonModel = createModel(context, () => IconButtonModel());
  }

  @override
  void dispose() {
    iconButtonModel.dispose();
  }
}

import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/protocol/protocol_measurement_tile/protocol_measurement_tile_widget.dart';
import 'dart:ui';
import 'measurement_checklist_widget.dart' show MeasurementChecklistWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MeasurementChecklistModel
    extends FlutterFlowModel<MeasurementChecklistWidget> {
  ///  Local state fields for this component.

  String? localSelectedMeasurementOption;

  String? localOptionLabel;

  ///  State fields for stateful widgets in this component.

  // Model for icon_button component.
  late IconButtonModel iconButtonModel;

  @override
  void initState(BuildContext context) {
    iconButtonModel = createModel(context, () => IconButtonModel());
  }

  @override
  void dispose() {
    iconButtonModel.dispose();
  }
}

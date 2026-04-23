import '/badges/dynamic_badge/dynamic_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'health_data_card_widget.dart' show HealthDataCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HealthDataCardModel extends FlutterFlowModel<HealthDataCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for dynamic_badge component.
  late DynamicBadgeModel dynamicBadgeModel;

  @override
  void initState(BuildContext context) {
    dynamicBadgeModel = createModel(context, () => DynamicBadgeModel());
  }

  @override
  void dispose() {
    dynamicBadgeModel.dispose();
  }
}

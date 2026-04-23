import '/components/payment_list_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'plan_list_widget.dart' show PlanListWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PlanListModel extends FlutterFlowModel<PlanListWidget> {
  ///  Local state fields for this component.

  bool isOpen = false;

  ///  State fields for stateful widgets in this component.

  // Model for payment_list_item component.
  late PaymentListItemModel paymentListItemModel;

  @override
  void initState(BuildContext context) {
    paymentListItemModel = createModel(context, () => PaymentListItemModel());
  }

  @override
  void dispose() {
    paymentListItemModel.dispose();
  }
}

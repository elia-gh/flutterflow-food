import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/image_and_video_content/profile_icon/profile_icon_widget.dart';
import 'dart:ui';
import 'food_overview_single_card_dynamic_icon_widget.dart'
    show FoodOverviewSingleCardDynamicIconWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FoodOverviewSingleCardDynamicIconModel
    extends FlutterFlowModel<FoodOverviewSingleCardDynamicIconWidget> {
  ///  Local state fields for this component.

  bool isFavourite = false;

  ///  State fields for stateful widgets in this component.

  // Model for profile_icon component.
  late ProfileIconModel profileIconModel;

  @override
  void initState(BuildContext context) {
    profileIconModel = createModel(context, () => ProfileIconModel());
  }

  @override
  void dispose() {
    profileIconModel.dispose();
  }
}

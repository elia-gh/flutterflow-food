import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/graphs/rating_list_item/rating_list_item_widget.dart';
import 'dart:ui';
import 'review_card_widget.dart' show ReviewCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ReviewCardModel extends FlutterFlowModel<ReviewCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for rating_list_item component.
  late RatingListItemModel ratingListItemModel;

  @override
  void initState(BuildContext context) {
    ratingListItemModel = createModel(context, () => RatingListItemModel());
  }

  @override
  void dispose() {
    ratingListItemModel.dispose();
  }
}

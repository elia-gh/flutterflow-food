import '/cards/cardcomponents/item_slider_button/item_slider_button_widget.dart';
import '/cards/cardcomponents/slidable_list_item/slidable_list_item_widget.dart';
import '/cards/medium_list_card/medium_list_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'cards_swipe_action_test_page_widget.dart'
    show CardsSwipeActionTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class CardsSwipeActionTestPageModel
    extends FlutterFlowModel<CardsSwipeActionTestPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for slidable_list_item component.
  late SlidableListItemModel slidableListItemModel1;
  // Model for slidable_list_item component.
  late SlidableListItemModel slidableListItemModel2;
  // Model for slidable_list_item component.
  late SlidableListItemModel slidableListItemModel3;
  // Model for slidable_list_item component.
  late SlidableListItemModel slidableListItemModel4;

  @override
  void initState(BuildContext context) {
    slidableListItemModel1 =
        createModel(context, () => SlidableListItemModel());
    slidableListItemModel2 =
        createModel(context, () => SlidableListItemModel());
    slidableListItemModel3 =
        createModel(context, () => SlidableListItemModel());
    slidableListItemModel4 =
        createModel(context, () => SlidableListItemModel());
  }

  @override
  void dispose() {
    slidableListItemModel1.dispose();
    slidableListItemModel2.dispose();
    slidableListItemModel3.dispose();
    slidableListItemModel4.dispose();
  }
}

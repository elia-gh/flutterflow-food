import '/cards/collection_cards/collection_cards_widget.dart';
import '/cards/column_card/column_card_widget.dart';
import '/cards/dashboard_card/dashboard_card_widget.dart';
import '/cards/food_card/food_card_widget.dart';
import '/cards/large_food_single_card/large_food_single_card_widget.dart';
import '/cards/medium_list_card/medium_list_card_widget.dart';
import '/cards/notification_card/notification_card_widget.dart';
import '/cards/small_list_card/small_list_card_widget.dart';
import '/cards/stats_card/stats_card_widget.dart';
import '/fitness/workout_medium_list_cards/workout_medium_list_cards_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/random_data_util.dart' as random_data;
import 'cards_test_page_widget.dart' show CardsTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';

class CardsTestPageModel extends FlutterFlowModel<CardsTestPageWidget> {
  ///  Local state fields for this page.

  List<String> sampleimageList = [
    'https://images.pexels.com/photos/32828183/pexels-photo-32828183.jpeg',
    'https://images.pexels.com/photos/32828183/pexels-photo-32828183.jpeg',
    'https://images.pexels.com/photos/32828183/pexels-photo-32828183.jpeg',
    'https://images.pexels.com/photos/32828183/pexels-photo-32828183.jpeg'
  ];
  void addToSampleimageList(String item) => sampleimageList.add(item);
  void removeFromSampleimageList(String item) => sampleimageList.remove(item);
  void removeAtIndexFromSampleimageList(int index) =>
      sampleimageList.removeAt(index);
  void insertAtIndexInSampleimageList(int index, String item) =>
      sampleimageList.insert(index, item);
  void updateSampleimageListAtIndex(int index, Function(String) updateFn) =>
      sampleimageList[index] = updateFn(sampleimageList[index]);

  ///  State fields for stateful widgets in this page.

  // Model for small_list_card component.
  late SmallListCardModel smallListCardModel1;
  // Model for small_list_card component.
  late SmallListCardModel smallListCardModel2;
  // Model for medium_list_card component.
  late MediumListCardModel mediumListCardModel1;
  // Model for medium_list_card component.
  late MediumListCardModel mediumListCardModel2;
  // Model for medium_list_card component.
  late MediumListCardModel mediumListCardModel3;
  // Model for medium_list_card component.
  late MediumListCardModel mediumListCardModel4;
  // Model for food_card component.
  late FoodCardModel foodCardModel;
  // Model for workout_medium_list_cards component.
  late WorkoutMediumListCardsModel workoutMediumListCardsModel;
  // Model for column_card component.
  late ColumnCardModel columnCardModel;
  // Model for stats_card component.
  late StatsCardModel statsCardModel;
  // Model for large_food_single_card component.
  late LargeFoodSingleCardModel largeFoodSingleCardModel;
  // Model for notification_card component.
  late NotificationCardModel notificationCardModel;
  // Model for dashboard_card component.
  late DashboardCardModel dashboardCardModel;
  // Model for collection_cards component.
  late CollectionCardsModel collectionCardsModel;

  @override
  void initState(BuildContext context) {
    smallListCardModel1 = createModel(context, () => SmallListCardModel());
    smallListCardModel2 = createModel(context, () => SmallListCardModel());
    mediumListCardModel1 = createModel(context, () => MediumListCardModel());
    mediumListCardModel2 = createModel(context, () => MediumListCardModel());
    mediumListCardModel3 = createModel(context, () => MediumListCardModel());
    mediumListCardModel4 = createModel(context, () => MediumListCardModel());
    foodCardModel = createModel(context, () => FoodCardModel());
    workoutMediumListCardsModel =
        createModel(context, () => WorkoutMediumListCardsModel());
    columnCardModel = createModel(context, () => ColumnCardModel());
    statsCardModel = createModel(context, () => StatsCardModel());
    largeFoodSingleCardModel =
        createModel(context, () => LargeFoodSingleCardModel());
    notificationCardModel = createModel(context, () => NotificationCardModel());
    dashboardCardModel = createModel(context, () => DashboardCardModel());
    collectionCardsModel = createModel(context, () => CollectionCardsModel());
  }

  @override
  void dispose() {
    smallListCardModel1.dispose();
    smallListCardModel2.dispose();
    mediumListCardModel1.dispose();
    mediumListCardModel2.dispose();
    mediumListCardModel3.dispose();
    mediumListCardModel4.dispose();
    foodCardModel.dispose();
    workoutMediumListCardsModel.dispose();
    columnCardModel.dispose();
    statsCardModel.dispose();
    largeFoodSingleCardModel.dispose();
    notificationCardModel.dispose();
    dashboardCardModel.dispose();
    collectionCardsModel.dispose();
  }
}

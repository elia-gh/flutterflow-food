import '/flutter_flow/flutter_flow_util.dart';
import 'food_dashboard_component_widget.dart' show FoodDashboardComponentWidget;
import 'package:whitelableapp_components_library_zjscap/cards/food_dash_card/food_dash_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/food_dashboard_list_tile/food_dashboard_list_tile_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/food_dashboard_tile_whitelabel/food_dashboard_tile_whitelabel_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/track_dash_card_with_image/track_dash_card_with_image_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:flutter/material.dart';

class FoodDashboardComponentModel
    extends FlutterFlowModel<FoodDashboardComponentWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for food_dashboard_tile_whitelabel component.
  late whitelableapp_components_library_zjscap.FoodDashboardTileWhitelabelModel
      foodDashboardTileWhitelabelModel1;
  // Model for food_dashboard_tile_whitelabel component.
  late whitelableapp_components_library_zjscap.FoodDashboardTileWhitelabelModel
      foodDashboardTileWhitelabelModel2;
  // Model for food_dashboard_tile_whitelabel component.
  late whitelableapp_components_library_zjscap.FoodDashboardTileWhitelabelModel
      foodDashboardTileWhitelabelModel3;
  // Model for track_dash_card_with_image component.
  late whitelableapp_components_library_zjscap.TrackDashCardWithImageModel
      trackDashCardWithImageModel;
  // Model for food_dashboard_list_tile component.
  late whitelableapp_components_library_zjscap.FoodDashboardListTileModel
      foodDashboardListTileModel1;
  // Model for food_dashboard_list_tile component.
  late whitelableapp_components_library_zjscap.FoodDashboardListTileModel
      foodDashboardListTileModel2;
  // Model for food_dash_card component.
  late whitelableapp_components_library_zjscap.FoodDashCardModel
      foodDashCardModel;

  @override
  void initState(BuildContext context) {
    foodDashboardTileWhitelabelModel1 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .FoodDashboardTileWhitelabelModel());
    foodDashboardTileWhitelabelModel2 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .FoodDashboardTileWhitelabelModel());
    foodDashboardTileWhitelabelModel3 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .FoodDashboardTileWhitelabelModel());
    trackDashCardWithImageModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .TrackDashCardWithImageModel());
    foodDashboardListTileModel1 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .FoodDashboardListTileModel());
    foodDashboardListTileModel2 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .FoodDashboardListTileModel());
    foodDashCardModel =
        whitelableapp_components_library_zjscap_util.createModel(context,
            () => whitelableapp_components_library_zjscap.FoodDashCardModel());
  }

  @override
  void dispose() {
    foodDashboardTileWhitelabelModel1.dispose();
    foodDashboardTileWhitelabelModel2.dispose();
    foodDashboardTileWhitelabelModel3.dispose();
    trackDashCardWithImageModel.dispose();
    foodDashboardListTileModel1.dispose();
    foodDashboardListTileModel2.dispose();
    foodDashCardModel.dispose();
  }
}

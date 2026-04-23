import '/backend/api_requests/api_calls.dart';
import '/components/diary_subcontent_food_list/diary_subcontent_food_list_widget.dart';
import '/components/diary_subcontent_header/diary_subcontent_header_widget.dart';
import '/components/water_diary_header/water_diary_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'food_diary_component_widget.dart' show FoodDiaryComponentWidget;
import 'package:whitelableapp_components_library_zjscap/buttons/button/tertiary_button_with_icon/tertiary_button_with_icon_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/pickers/weekview_date_picker/weekview_date_picker_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_xl_water_settings/subcard_xl_water_settings_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/tooltips/horizontal_tooltip_legend_stats/horizontal_tooltip_legend_stats_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';

class FoodDiaryComponentModel
    extends FlutterFlowModel<FoodDiaryComponentWidget> {
  ///  Local state fields for this component.

  List<String> datesList = [];
  void addToDatesList(String item) => datesList.add(item);
  void removeFromDatesList(String item) => datesList.remove(item);
  void removeAtIndexFromDatesList(int index) => datesList.removeAt(index);
  void insertAtIndexInDatesList(int index, String item) =>
      datesList.insert(index, item);
  void updateDatesListAtIndex(int index, Function(String) updateFn) =>
      datesList[index] = updateFn(datesList[index]);

  String? selectedDate = '9';

  String? currentWaterIntakePerDate = '0';

  bool isMidBreakfastLunchSnackEnabled = false;

  bool isMidLunchDinnerSnackEnabled = false;

  bool isLateDinnerSnack = false;

  List<dynamic> foodDiaryDataPerDate = [];
  void addToFoodDiaryDataPerDate(dynamic item) =>
      foodDiaryDataPerDate.add(item);
  void removeFromFoodDiaryDataPerDate(dynamic item) =>
      foodDiaryDataPerDate.remove(item);
  void removeAtIndexFromFoodDiaryDataPerDate(int index) =>
      foodDiaryDataPerDate.removeAt(index);
  void insertAtIndexInFoodDiaryDataPerDate(int index, dynamic item) =>
      foodDiaryDataPerDate.insert(index, item);
  void updateFoodDiaryDataPerDateAtIndex(
          int index, Function(dynamic) updateFn) =>
      foodDiaryDataPerDate[index] = updateFn(foodDiaryDataPerDate[index]);

  List<String> sampleFoodDiaryList = ['13', '6'];
  void addToSampleFoodDiaryList(String item) => sampleFoodDiaryList.add(item);
  void removeFromSampleFoodDiaryList(String item) =>
      sampleFoodDiaryList.remove(item);
  void removeAtIndexFromSampleFoodDiaryList(int index) =>
      sampleFoodDiaryList.removeAt(index);
  void insertAtIndexInSampleFoodDiaryList(int index, String item) =>
      sampleFoodDiaryList.insert(index, item);
  void updateSampleFoodDiaryListAtIndex(int index, Function(String) updateFn) =>
      sampleFoodDiaryList[index] = updateFn(sampleFoodDiaryList[index]);

  String? breakfastTime;

  String? morningSnackTime;

  String? lunchTime;

  String? afternoonSnackTime;

  String? dinnerTime;

  dynamic foodGoal;

  String? selectedWaterData;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - getThisWeekDayNumbers] action in FoodDiaryComponent widget.
  List<String>? dateList;
  // Stores action output result for [Backend Call - API (List food diary per date)] action in FoodDiaryComponent widget.
  ApiCallResponse? foodDiaryListPerDate;
  // Stores action output result for [Backend Call - API (Get Food Diary Chrono)] action in FoodDiaryComponent widget.
  ApiCallResponse? foodMealTimeListResult2;
  // Stores action output result for [Backend Call - API (Get Water Intake Per Date)] action in FoodDiaryComponent widget.
  ApiCallResponse? getWaterIntakeResult2;
  // Stores action output result for [Backend Call - API (Get User Diary Goals)] action in FoodDiaryComponent widget.
  ApiCallResponse? diaryGoalsList2;
  // Model for weekview_date_picker component.
  late whitelableapp_components_library_zjscap.WeekviewDatePickerModel
      weekviewDatePickerModel;
  // Stores action output result for [Backend Call - API (List food diary per date)] action in weekview_date_picker widget.
  ApiCallResponse? foodDiaryListPerDateResult;
  // Stores action output result for [Backend Call - API (Get Food Diary Chrono)] action in weekview_date_picker widget.
  ApiCallResponse? foodMealTimeListResult;
  // Stores action output result for [Backend Call - API (Get Water Intake Per Date)] action in weekview_date_picker widget.
  ApiCallResponse? getWaterIntakeResult;
  // Stores action output result for [Backend Call - API (Get User Diary Goals)] action in weekview_date_picker widget.
  ApiCallResponse? diaryGoalsList;
  // Model for horizontal_tooltip_legend_stats component.
  late whitelableapp_components_library_zjscap.HorizontalTooltipLegendStatsModel
      horizontalTooltipLegendStatsModel1;
  // Model for horizontal_tooltip_legend_stats component.
  late whitelableapp_components_library_zjscap.HorizontalTooltipLegendStatsModel
      horizontalTooltipLegendStatsModel2;
  // Model for horizontal_tooltip_legend_stats component.
  late whitelableapp_components_library_zjscap.HorizontalTooltipLegendStatsModel
      horizontalTooltipLegendStatsModel3;
  // Model for horizontal_tooltip_legend_stats component.
  late whitelableapp_components_library_zjscap.HorizontalTooltipLegendStatsModel
      horizontalTooltipLegendStatsModel4;
  // Model for water_diary_header component.
  late WaterDiaryHeaderModel waterDiaryHeaderModel;
  // Model for subcard_xl_water_settings component.
  late whitelableapp_components_library_zjscap.SubcardXlWaterSettingsModel
      subcardXlWaterSettingsModel;
  // Model for breakfast_empty_list.
  late DiarySubcontentHeaderModel breakfastEmptyListModel;
  // Model for breakfast_list.
  late DiarySubcontentFoodListModel breakfastListModel;
  // Model for add_morning_snack_button.
  late whitelableapp_components_library_zjscap.TertiaryButtonWithIconModel
      addMorningSnackButtonModel;
  // Model for morning_snack_empty_list.
  late DiarySubcontentHeaderModel morningSnackEmptyListModel;
  // Model for morning_snack_list.
  late DiarySubcontentFoodListModel morningSnackListModel;
  // Model for lunch_empty_list.
  late DiarySubcontentHeaderModel lunchEmptyListModel;
  // Model for lunch_list.
  late DiarySubcontentFoodListModel lunchListModel;
  // Model for Tertiary_buttonWithIcon component.
  late whitelableapp_components_library_zjscap.TertiaryButtonWithIconModel
      tertiaryButtonWithIconModel1;
  // Model for afternoon_snack_empty_list.
  late DiarySubcontentHeaderModel afternoonSnackEmptyListModel;
  // Model for afternoon_snack_list.
  late DiarySubcontentFoodListModel afternoonSnackListModel;
  // Model for dinner_empty_list.
  late DiarySubcontentHeaderModel dinnerEmptyListModel;
  // Model for dinner_list.
  late DiarySubcontentFoodListModel dinnerListModel;
  // Model for Tertiary_buttonWithIcon component.
  late whitelableapp_components_library_zjscap.TertiaryButtonWithIconModel
      tertiaryButtonWithIconModel2;
  // Model for midnight_snack_empty_list.
  late DiarySubcontentHeaderModel midnightSnackEmptyListModel;

  @override
  void initState(BuildContext context) {
    weekviewDatePickerModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .WeekviewDatePickerModel());
    horizontalTooltipLegendStatsModel1 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .HorizontalTooltipLegendStatsModel());
    horizontalTooltipLegendStatsModel2 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .HorizontalTooltipLegendStatsModel());
    horizontalTooltipLegendStatsModel3 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .HorizontalTooltipLegendStatsModel());
    horizontalTooltipLegendStatsModel4 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .HorizontalTooltipLegendStatsModel());
    waterDiaryHeaderModel = createModel(context, () => WaterDiaryHeaderModel());
    subcardXlWaterSettingsModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SubcardXlWaterSettingsModel());
    breakfastEmptyListModel =
        createModel(context, () => DiarySubcontentHeaderModel());
    breakfastListModel =
        createModel(context, () => DiarySubcontentFoodListModel());
    addMorningSnackButtonModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .TertiaryButtonWithIconModel());
    morningSnackEmptyListModel =
        createModel(context, () => DiarySubcontentHeaderModel());
    morningSnackListModel =
        createModel(context, () => DiarySubcontentFoodListModel());
    lunchEmptyListModel =
        createModel(context, () => DiarySubcontentHeaderModel());
    lunchListModel = createModel(context, () => DiarySubcontentFoodListModel());
    tertiaryButtonWithIconModel1 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .TertiaryButtonWithIconModel());
    afternoonSnackEmptyListModel =
        createModel(context, () => DiarySubcontentHeaderModel());
    afternoonSnackListModel =
        createModel(context, () => DiarySubcontentFoodListModel());
    dinnerEmptyListModel =
        createModel(context, () => DiarySubcontentHeaderModel());
    dinnerListModel =
        createModel(context, () => DiarySubcontentFoodListModel());
    tertiaryButtonWithIconModel2 =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .TertiaryButtonWithIconModel());
    midnightSnackEmptyListModel =
        createModel(context, () => DiarySubcontentHeaderModel());
  }

  @override
  void dispose() {
    weekviewDatePickerModel.dispose();
    horizontalTooltipLegendStatsModel1.dispose();
    horizontalTooltipLegendStatsModel2.dispose();
    horizontalTooltipLegendStatsModel3.dispose();
    horizontalTooltipLegendStatsModel4.dispose();
    waterDiaryHeaderModel.dispose();
    subcardXlWaterSettingsModel.dispose();
    breakfastEmptyListModel.dispose();
    breakfastListModel.dispose();
    addMorningSnackButtonModel.dispose();
    morningSnackEmptyListModel.dispose();
    morningSnackListModel.dispose();
    lunchEmptyListModel.dispose();
    lunchListModel.dispose();
    tertiaryButtonWithIconModel1.dispose();
    afternoonSnackEmptyListModel.dispose();
    afternoonSnackListModel.dispose();
    dinnerEmptyListModel.dispose();
    dinnerListModel.dispose();
    tertiaryButtonWithIconModel2.dispose();
    midnightSnackEmptyListModel.dispose();
  }
}

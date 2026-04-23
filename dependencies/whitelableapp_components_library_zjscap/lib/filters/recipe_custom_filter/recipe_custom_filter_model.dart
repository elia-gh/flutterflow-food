import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/cards/food_card_remove_list/food_card_remove_list_widget.dart';
import '/cards/food_search_result_card/food_search_result_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/inputs/textfield/textfield_widget.dart';
import '/list_items/list_item_checkbox/list_item_checkbox_widget.dart';
import 'dart:ui';
import 'recipe_custom_filter_widget.dart' show RecipeCustomFilterWidget;
import 'package:expandable/expandable.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class RecipeCustomFilterModel
    extends FlutterFlowModel<RecipeCustomFilterWidget> {
  ///  Local state fields for this component.

  List<String> selectedFilters = [];
  void addToSelectedFilters(String item) => selectedFilters.add(item);
  void removeFromSelectedFilters(String item) => selectedFilters.remove(item);
  void removeAtIndexFromSelectedFilters(int index) =>
      selectedFilters.removeAt(index);
  void insertAtIndexInSelectedFilters(int index, String item) =>
      selectedFilters.insert(index, item);
  void updateSelectedFiltersAtIndex(int index, Function(String) updateFn) =>
      selectedFilters[index] = updateFn(selectedFilters[index]);

  /// Holds current search input
  String searchQuery = '\"\"';

  /// Stores added foods
  List<String> selectedFoods = [];
  void addToSelectedFoods(String item) => selectedFoods.add(item);
  void removeFromSelectedFoods(String item) => selectedFoods.remove(item);
  void removeAtIndexFromSelectedFoods(int index) =>
      selectedFoods.removeAt(index);
  void insertAtIndexInSelectedFoods(int index, String item) =>
      selectedFoods.insert(index, item);
  void updateSelectedFoodsAtIndex(int index, Function(String) updateFn) =>
      selectedFoods[index] = updateFn(selectedFoods[index]);

  bool isTyping = false;

  bool showRemoveList = false;

  bool showMoreCourses = false;

  bool showMoreCuisines = false;

  List<String> mockCoursesList = ['Soups', 'Desserts', 'Beverages', 'Snacks'];
  void addToMockCoursesList(String item) => mockCoursesList.add(item);
  void removeFromMockCoursesList(String item) => mockCoursesList.remove(item);
  void removeAtIndexFromMockCoursesList(int index) =>
      mockCoursesList.removeAt(index);
  void insertAtIndexInMockCoursesList(int index, String item) =>
      mockCoursesList.insert(index, item);
  void updateMockCoursesListAtIndex(int index, Function(String) updateFn) =>
      mockCoursesList[index] = updateFn(mockCoursesList[index]);

  List<String> mockCuisinesList = [
    'Italian',
    'Mexican',
    'Japanese',
    'Filipino',
    'Korean'
  ];
  void addToMockCuisinesList(String item) => mockCuisinesList.add(item);
  void removeFromMockCuisinesList(String item) => mockCuisinesList.remove(item);
  void removeAtIndexFromMockCuisinesList(int index) =>
      mockCuisinesList.removeAt(index);
  void insertAtIndexInMockCuisinesList(int index, String item) =>
      mockCuisinesList.insert(index, item);
  void updateMockCuisinesListAtIndex(int index, Function(String) updateFn) =>
      mockCuisinesList[index] = updateFn(mockCuisinesList[index]);

  List<String> mergedFilterList = [];
  void addToMergedFilterList(String item) => mergedFilterList.add(item);
  void removeFromMergedFilterList(String item) => mergedFilterList.remove(item);
  void removeAtIndexFromMergedFilterList(int index) =>
      mergedFilterList.removeAt(index);
  void insertAtIndexInMergedFilterList(int index, String item) =>
      mergedFilterList.insert(index, item);
  void updateMergedFilterListAtIndex(int index, Function(String) updateFn) =>
      mergedFilterList[index] = updateFn(mergedFilterList[index]);

  bool? hasClickedSeeMore = false;

  int maxFilterItemsDisplayed = 3;

  ///  State fields for stateful widgets in this component.

  // Model for Secondary_button component.
  late SecondaryButtonModel secondaryButtonModel;
  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Model for textfield component.
  late TextfieldModel textfieldModel;
  // Model for food_card_remove_list component.
  late FoodCardRemoveListModel foodCardRemoveListModel;
  // Models for list_item_checkbox dynamic component.
  late FlutterFlowDynamicModels<ListItemCheckboxModel> listItemCheckboxModels1;
  // Models for list_item_checkbox dynamic component.
  late FlutterFlowDynamicModels<ListItemCheckboxModel> listItemCheckboxModels2;

  @override
  void initState(BuildContext context) {
    secondaryButtonModel = createModel(context, () => SecondaryButtonModel());
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
    textfieldModel = createModel(context, () => TextfieldModel());
    foodCardRemoveListModel =
        createModel(context, () => FoodCardRemoveListModel());
    listItemCheckboxModels1 =
        FlutterFlowDynamicModels(() => ListItemCheckboxModel());
    listItemCheckboxModels2 =
        FlutterFlowDynamicModels(() => ListItemCheckboxModel());
  }

  @override
  void dispose() {
    secondaryButtonModel.dispose();
    primaryButtonModel.dispose();
    textfieldModel.dispose();
    foodCardRemoveListModel.dispose();
    listItemCheckboxModels1.dispose();
    listItemCheckboxModels2.dispose();
  }
}

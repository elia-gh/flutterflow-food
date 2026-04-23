import '/flutter_flow/flutter_flow_util.dart';
import '/page_components/food_preparation_single_item_detail_component/food_preparation_single_item_detail_component_widget.dart';
import 'food_preparation_single_item_detail_widget.dart'
    show FoodPreparationSingleItemDetailWidget;
import 'package:flutter/material.dart';

class FoodPreparationSingleItemDetailModel
    extends FlutterFlowModel<FoodPreparationSingleItemDetailWidget> {
  ///  Local state fields for this page.

  String selectedTab = 'about';

  List<String> categoriesList = [
    'Fruits',
    'Vegetables',
    'Seeds',
    'Milk',
    'Yogurt'
  ];
  void addToCategoriesList(String item) => categoriesList.add(item);
  void removeFromCategoriesList(String item) => categoriesList.remove(item);
  void removeAtIndexFromCategoriesList(int index) =>
      categoriesList.removeAt(index);
  void insertAtIndexInCategoriesList(int index, String item) =>
      categoriesList.insert(index, item);
  void updateCategoriesListAtIndex(int index, Function(String) updateFn) =>
      categoriesList[index] = updateFn(categoriesList[index]);

  ///  State fields for stateful widgets in this page.

  // Model for FoodPreparationSingleItemDetailComponent component.
  late FoodPreparationSingleItemDetailComponentModel
      foodPreparationSingleItemDetailComponentModel;

  @override
  void initState(BuildContext context) {
    foodPreparationSingleItemDetailComponentModel = createModel(
        context, () => FoodPreparationSingleItemDetailComponentModel());
  }

  @override
  void dispose() {
    foodPreparationSingleItemDetailComponentModel.dispose();
  }
}

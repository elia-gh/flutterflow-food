import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _authToken = prefs.getString('ff_authToken') ?? _authToken;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_filterData')) {
        try {
          _filterData = jsonDecode(prefs.getString('ff_filterData') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      if (prefs.containsKey('ff_recipeFilterData')) {
        try {
          _recipeFilterData =
              jsonDecode(prefs.getString('ff_recipeFilterData') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _FoodDiaryListPerDate =
          prefs.getStringList('ff_FoodDiaryListPerDate')?.map((x) {
                try {
                  return jsonDecode(x);
                } catch (e) {
                  print("Can't decode persisted json. Error: $e.");
                  return {};
                }
              }).toList() ??
              _FoodDiaryListPerDate;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _authToken = '';
  String get authToken => _authToken;
  set authToken(String value) {
    _authToken = value;
    prefs.setString('ff_authToken', value);
  }

  List<String> _foodCategories = [
    'Vegetable',
    'Protein',
    'Drinks',
    'Dairy',
    'Pasta'
  ];
  List<String> get foodCategories => _foodCategories;
  set foodCategories(List<String> value) {
    _foodCategories = value;
  }

  void addToFoodCategories(String value) {
    foodCategories.add(value);
  }

  void removeFromFoodCategories(String value) {
    foodCategories.remove(value);
  }

  void removeAtIndexFromFoodCategories(int index) {
    foodCategories.removeAt(index);
  }

  void updateFoodCategoriesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    foodCategories[index] = updateFn(_foodCategories[index]);
  }

  void insertAtIndexInFoodCategories(int index, String value) {
    foodCategories.insert(index, value);
  }

  List<String> _recipeTabList = [
    'Suggested',
    'All Recipes',
    'Favourites',
    'Saved'
  ];
  List<String> get recipeTabList => _recipeTabList;
  set recipeTabList(List<String> value) {
    _recipeTabList = value;
  }

  void addToRecipeTabList(String value) {
    recipeTabList.add(value);
  }

  void removeFromRecipeTabList(String value) {
    recipeTabList.remove(value);
  }

  void removeAtIndexFromRecipeTabList(int index) {
    recipeTabList.removeAt(index);
  }

  void updateRecipeTabListAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    recipeTabList[index] = updateFn(_recipeTabList[index]);
  }

  void insertAtIndexInRecipeTabList(int index, String value) {
    recipeTabList.insert(index, value);
  }

  List<dynamic> _reviewsSampleData = [
    jsonDecode(
        '{\"name\":\"John Doe\",\"date\":\"July 03, 2025\",\"ratings\":4,\"avatar\":\"https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250\",\"description\":\"Thoroughly rinse and then cook quinoa. While the quinoa is cooking, prepare the chicken thighs by combining garlic powder, onion powder, oregano, salt, and pepper in a bowl. Season the chicken with the spice mixture, then cook in a large skillet set over medium-high heat with some olive oil. Once cooked, remove the chicken from the skillet and drizzle with fresh lemon juice. Let cool a bit before cutting into bite-size pieces.\",\"photo_review\":\"https://images.unsplash.com/photo-1432139555190-58524dae6a55?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxOHx8Zm9vZHxlbnwwfHx8fDE3NTE0NTU0MzZ8MA&ixlib=rb-4.1.0&q=80&w=1080\"}'),
    jsonDecode(
        '{\"name\":\"John Doe\",\"date\":\"July 03, 2025\",\"ratings\":4,\"avatar\":\"https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250\",\"description\":\"Thoroughly rinse and then cook quinoa. While the quinoa is cooking, prepare the chicken thighs by combining garlic powder, onion powder, oregano, salt, and pepper in a bowl. Season the chicken with the spice mixture, then cook in a large skillet set over medium-high heat with some olive oil. Once cooked, remove the chicken from the skillet and drizzle with fresh lemon juice. Let cool a bit before cutting into bite-size pieces.\",\"photo_review\":\"https://images.unsplash.com/photo-1432139555190-58524dae6a55?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxOHx8Zm9vZHxlbnwwfHx8fDE3NTE0NTU0MzZ8MA&ixlib=rb-4.1.0&q=80&w=1080\"}'),
    jsonDecode(
        '{\"name\":\"John Doe\",\"date\":\"July 03, 2025\",\"ratings\":4,\"avatar\":\"https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250\",\"description\":\"Thoroughly rinse and then cook quinoa. While the quinoa is cooking, prepare the chicken thighs by combining garlic powder, onion powder, oregano, salt, and pepper in a bowl. Season the chicken with the spice mixture, then cook in a large skillet set over medium-high heat with some olive oil. Once cooked, remove the chicken from the skillet and drizzle with fresh lemon juice. Let cool a bit before cutting into bite-size pieces.\",\"photo_review\":\"https://images.unsplash.com/photo-1432139555190-58524dae6a55?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxOHx8Zm9vZHxlbnwwfHx8fDE3NTE0NTU0MzZ8MA&ixlib=rb-4.1.0&q=80&w=1080\"}')
  ];
  List<dynamic> get reviewsSampleData => _reviewsSampleData;
  set reviewsSampleData(List<dynamic> value) {
    _reviewsSampleData = value;
  }

  void addToReviewsSampleData(dynamic value) {
    reviewsSampleData.add(value);
  }

  void removeFromReviewsSampleData(dynamic value) {
    reviewsSampleData.remove(value);
  }

  void removeAtIndexFromReviewsSampleData(int index) {
    reviewsSampleData.removeAt(index);
  }

  void updateReviewsSampleDataAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    reviewsSampleData[index] = updateFn(_reviewsSampleData[index]);
  }

  void insertAtIndexInReviewsSampleData(int index, dynamic value) {
    reviewsSampleData.insert(index, value);
  }

  List<String> _recentSearches = ['Pasta'];
  List<String> get recentSearches => _recentSearches;
  set recentSearches(List<String> value) {
    _recentSearches = value;
  }

  void addToRecentSearches(String value) {
    recentSearches.add(value);
  }

  void removeFromRecentSearches(String value) {
    recentSearches.remove(value);
  }

  void removeAtIndexFromRecentSearches(int index) {
    recentSearches.removeAt(index);
  }

  void updateRecentSearchesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    recentSearches[index] = updateFn(_recentSearches[index]);
  }

  void insertAtIndexInRecentSearches(int index, String value) {
    recentSearches.insert(index, value);
  }

  dynamic _filterData = jsonDecode(
      '[{\"category\":\"CATEGORY\",\"items\":[{\"label\":\"Foods to Eat\",\"value\":\"Foods to Eat\"},{\"label\":\"Foods to Avoid\",\"value\":\"Foods to Avoid\"},{\"label\":\"Favorite Foods\",\"value\":\"Favorite Foods\"},{\"label\":\"All Foods\",\"value\":\"All Foods\"}]},{\"category\":\"FOOD TYPE\",\"items\":[{\"label\":\"Vegetables\",\"value\":\"Vegetables\"},{\"label\":\"Fruits\",\"value\":\"Fruits\"},{\"label\":\"Grains\",\"value\":\"Grains\"},{\"label\":\"Meats\",\"value\":\"Meats\"},{\"label\":\"Nuts\",\"value\":\"Nuts\"}]}]');
  dynamic get filterData => _filterData;
  set filterData(dynamic value) {
    _filterData = value;
    prefs.setString('ff_filterData', jsonEncode(value));
  }

  List<String> _selectedFoodFilters = [];
  List<String> get selectedFoodFilters => _selectedFoodFilters;
  set selectedFoodFilters(List<String> value) {
    _selectedFoodFilters = value;
  }

  void addToSelectedFoodFilters(String value) {
    selectedFoodFilters.add(value);
  }

  void removeFromSelectedFoodFilters(String value) {
    selectedFoodFilters.remove(value);
  }

  void removeAtIndexFromSelectedFoodFilters(int index) {
    selectedFoodFilters.removeAt(index);
  }

  void updateSelectedFoodFiltersAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    selectedFoodFilters[index] = updateFn(_selectedFoodFilters[index]);
  }

  void insertAtIndexInSelectedFoodFilters(int index, String value) {
    selectedFoodFilters.insert(index, value);
  }

  dynamic _micronutrientsSampleData = jsonDecode(
      '{\"fiber_g\":87,\"sugar_g\":245,\"saturated_fat_g\":46,\"polyunsaturated_fat_g\":32,\"monounsaturated_fat_g\":41,\"cholesterol_mg\":678,\"sodium_mg\":2458}');
  dynamic get micronutrientsSampleData => _micronutrientsSampleData;
  set micronutrientsSampleData(dynamic value) {
    _micronutrientsSampleData = value;
  }

  List<String> _foodIdListSample = ['89', '15', '669'];
  List<String> get foodIdListSample => _foodIdListSample;
  set foodIdListSample(List<String> value) {
    _foodIdListSample = value;
  }

  void addToFoodIdListSample(String value) {
    foodIdListSample.add(value);
  }

  void removeFromFoodIdListSample(String value) {
    foodIdListSample.remove(value);
  }

  void removeAtIndexFromFoodIdListSample(int index) {
    foodIdListSample.removeAt(index);
  }

  void updateFoodIdListSampleAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    foodIdListSample[index] = updateFn(_foodIdListSample[index]);
  }

  void insertAtIndexInFoodIdListSample(int index, String value) {
    foodIdListSample.insert(index, value);
  }

  dynamic _recipeFilterData = jsonDecode(
      '[{\"category\":\"MEAL TYPE\",\"items\":[{\"label\":\"Vegetarian\",\"value\":\"Vegetarian\"},{\"label\":\"Vegan\",\"value\":\"Vegan\"},{\"label\":\"Grain-Free\",\"value\":\"Grain-Free\"},{\"label\":\"Dairy-Free\",\"value\":\"Dairy-Free\"}]},{\"category\":\"COURSES\",\"items\":[{\"label\":\"Main Dishes\",\"value\":\"Main Dishes\"},{\"label\":\"Desserts\",\"value\":\"Desserts\"},{\"label\":\"Side Dishes\",\"value\":\"Side Dishes\"},{\"label\":\"Appetizers\",\"value\":\"Appetizers\"},{\"label\":\"Salads\",\"value\":\"Salads\"}]},{\"category\":\"CUISINES\",\"items\":[{\"label\":\"African\",\"value\":\"African\"},{\"label\":\"American\",\"value\":\"American\"},{\"label\":\"Asian\",\"value\":\"Asian\"}]}]');
  dynamic get recipeFilterData => _recipeFilterData;
  set recipeFilterData(dynamic value) {
    _recipeFilterData = value;
    prefs.setString('ff_recipeFilterData', jsonEncode(value));
  }

  List<dynamic> _waterData = [
    jsonDecode('{\"label\":\"50 ml\",\"value\":\"50\",\"isChecked\":true}'),
    jsonDecode('{\"label\":\"100 ml\",\"value\":\"100\",\"isChecked\":false}'),
    jsonDecode('{\"label\":\"100 ml\",\"value\":\"100\",\"isChecked\":false}'),
    jsonDecode(
        '{\"label\":\"200 ml (150 ml)\",\"value\":\"200\",\"isChecked\":false}'),
    jsonDecode(
        '{\"label\":\"250 ml (Cup)\",\"value\":\"250\",\"isChecked\":false}'),
    jsonDecode('{\"label\":\"300 ml\",\"value\":\"300\",\"isChecked\":false}'),
    jsonDecode(
        '{\"label\":\"350 ml (Can)\",\"value\":\"350\",\"isChecked\":false}'),
    jsonDecode('{\"label\":\"400 ml\",\"value\":\"400\",\"isChecked\":false}'),
    jsonDecode('{\"label\":\"450 ml\",\"value\":\"450\",\"isChecked\":false}'),
    jsonDecode(
        '{\"label\":\"500 ml (Water Bottle)\",\"value\":\"500\",\"isChecked\":false}')
  ];
  List<dynamic> get waterData => _waterData;
  set waterData(List<dynamic> value) {
    _waterData = value;
  }

  void addToWaterData(dynamic value) {
    waterData.add(value);
  }

  void removeFromWaterData(dynamic value) {
    waterData.remove(value);
  }

  void removeAtIndexFromWaterData(int index) {
    waterData.removeAt(index);
  }

  void updateWaterDataAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    waterData[index] = updateFn(_waterData[index]);
  }

  void insertAtIndexInWaterData(int index, dynamic value) {
    waterData.insert(index, value);
  }

  List<dynamic> _FoodDiaryListPerDate = [
    jsonDecode(
        '{\"id\":null,\"mealtype\":{\"id\":1,\"name\":\"Breakfast\",\"sort_order\":20,\"is_snack\":false,\"include\":true,\"recipe_courses\":[6,13,9]},\"entry_date\":null,\"time_consumed\":null}'),
    jsonDecode(
        '{\"id\":null,\"mealtype\":{\"id\":2,\"name\":\"Morning Snack\",\"sort_order\":20,\"is_snack\":true,\"include\":true,\"recipe_courses\":[12,4,3,2]},\"entry_date\":null,\"time_consumed\":null}'),
    jsonDecode(
        '{\"id\":null,\"mealtype\":{\"id\":3,\"name\":\"Lunch\",\"sort_order\":30,\"is_snack\":false,\"include\":true,\"recipe_courses\":[13,1,5]},\"entry_date\":null,\"time_consumed\":null}'),
    jsonDecode(
        '{\"id\":null,\"mealtype\":{\"id\":4,\"name\":\"Afternoon Snack\",\"sort_order\":40,\"is_snack\":true,\"include\":true,\"recipe_courses\":[12,4,3,2]},\"entry_date\":null,\"time_consumed\":null}'),
    jsonDecode(
        '{\"id\":null,\"mealtype\":{\"id\":5,\"name\":\"Dinner\",\"sort_order\":50,\"is_snack\":false,\"include\":true,\"recipe_courses\":[1,13,8]},\"entry_date\":null,\"time_consumed\":null}')
  ];
  List<dynamic> get FoodDiaryListPerDate => _FoodDiaryListPerDate;
  set FoodDiaryListPerDate(List<dynamic> value) {
    _FoodDiaryListPerDate = value;
    prefs.setStringList(
        'ff_FoodDiaryListPerDate', value.map((x) => jsonEncode(x)).toList());
  }

  void addToFoodDiaryListPerDate(dynamic value) {
    FoodDiaryListPerDate.add(value);
    prefs.setStringList('ff_FoodDiaryListPerDate',
        _FoodDiaryListPerDate.map((x) => jsonEncode(x)).toList());
  }

  void removeFromFoodDiaryListPerDate(dynamic value) {
    FoodDiaryListPerDate.remove(value);
    prefs.setStringList('ff_FoodDiaryListPerDate',
        _FoodDiaryListPerDate.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromFoodDiaryListPerDate(int index) {
    FoodDiaryListPerDate.removeAt(index);
    prefs.setStringList('ff_FoodDiaryListPerDate',
        _FoodDiaryListPerDate.map((x) => jsonEncode(x)).toList());
  }

  void updateFoodDiaryListPerDateAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    FoodDiaryListPerDate[index] = updateFn(_FoodDiaryListPerDate[index]);
    prefs.setStringList('ff_FoodDiaryListPerDate',
        _FoodDiaryListPerDate.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInFoodDiaryListPerDate(int index, dynamic value) {
    FoodDiaryListPerDate.insert(index, value);
    prefs.setStringList('ff_FoodDiaryListPerDate',
        _FoodDiaryListPerDate.map((x) => jsonEncode(x)).toList());
  }

  List<dynamic> _foodDailyScheduleList = [
    jsonDecode(
        '{\"label\":\"Breakfast\",\"sublabel\":\"Anytime between 8 am to 10:00 am\"}'),
    jsonDecode(
        '{\"label\":\"Lunch\",\"sublabel\":\"Anytime between 12 pm to 1 pm\"}'),
    jsonDecode(
        '{\"label\":\"Dinner\",\"sublabel\":\"Anytime between 6 pm to 8 pm\"}')
  ];
  List<dynamic> get foodDailyScheduleList => _foodDailyScheduleList;
  set foodDailyScheduleList(List<dynamic> value) {
    _foodDailyScheduleList = value;
  }

  void addToFoodDailyScheduleList(dynamic value) {
    foodDailyScheduleList.add(value);
  }

  void removeFromFoodDailyScheduleList(dynamic value) {
    foodDailyScheduleList.remove(value);
  }

  void removeAtIndexFromFoodDailyScheduleList(int index) {
    foodDailyScheduleList.removeAt(index);
  }

  void updateFoodDailyScheduleListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    foodDailyScheduleList[index] = updateFn(_foodDailyScheduleList[index]);
  }

  void insertAtIndexInFoodDailyScheduleList(int index, dynamic value) {
    foodDailyScheduleList.insert(index, value);
  }

  List<dynamic> _timelineListData = [
    jsonDecode(
        '{\"starting_time\":\"6:00 AM\",\"ending_time\":\"7:00 AM\",\"schedule_name\":\"Breakfast\",\"image_icon_link\":\"icon_fork_knife\",\"badge_color\":\"#4DB54E\",\"secondary_label\":\"100 Hug × 28 Hug\",\"secondary_badge_color\":\"#9C60FF\"}'),
    jsonDecode(
        '{\"starting_time\":\"7:30 AM\",\"ending_time\":\"8:00 AM\",\"schedule_name\":\"Drink\",\"image_icon_link\":\"icon_cup\",\"badge_color\":\"#3F8CFA\"}'),
    jsonDecode(
        '{\"starting_time\":\"9:30 AM\",\"ending_time\":\"10:00 AM\",\"schedule_name\":\"Morning snack\",\"image_icon_link\":\"icon_cookie\",\"badge_color\":\"#F69234\"}')
  ];
  List<dynamic> get timelineListData => _timelineListData;
  set timelineListData(List<dynamic> value) {
    _timelineListData = value;
  }

  void addToTimelineListData(dynamic value) {
    timelineListData.add(value);
  }

  void removeFromTimelineListData(dynamic value) {
    timelineListData.remove(value);
  }

  void removeAtIndexFromTimelineListData(int index) {
    timelineListData.removeAt(index);
  }

  void updateTimelineListDataAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    timelineListData[index] = updateFn(_timelineListData[index]);
  }

  void insertAtIndexInTimelineListData(int index, dynamic value) {
    timelineListData.insert(index, value);
  }

  List<dynamic> _savedMealsSample = [
    jsonDecode(
        '{\"id\":8257,\"title\":\"Buffalo Cauliflower Wings with Vegan Ranch Dip\",\"images\":[\"https://dev-app.shae.ai/images/recipes/8257/Buffalo-Cauliflower-Wings-with-Vegan-Ranch-Dip-1506641004.jpg\"],\"prep_time\":15,\"cook_time\":50,\"instructions\":{\"metric\":[\"Heat oven to 220°C and roast cauliflower in oven for 40 minutes, turning after 20 mins.\",\"Remove cauliflower from heat and set aside.\",\"Whisk together egg replacer and set aside.\",\"Whisk soy milk with apple cider vinegar and set aside for 5 minutes to create soy buttermilk.\",\"In a large bowl whisk together egg replacer and soy buttermilk mixture.\",\"Whisk all of the ingredients for the seasoned flour together in a separate large bowl.\",\"To cook, you can use a deep fryer or a deep pan.\",\"If using a deep fryer, heat frying oil to 220°C.\",\"If using a deep pan, pour enough vegetable oil to measure 7.6 cm inside the pan.\",\"Cover with a lid and heat the oil over medium-high heat to 220°C.\",\"Dredge the cauliflower in the flour mixture and shake off any excess.\",\"Then dip the drumstick in your buttermilk mixture, and dredge the cauliflower again in flour mixture and place in a separate bowl or baking pan.\",\"Cook and handful of cauliflower drumsticks in the hot oil all at once. In a deep fryer this should cook up golden brown and crispy in about 3-4 minutes.\",\"If you are using a deep pan with a lid, turn the cauliflower occasionally.\",\"This should take about 3 to 6 minutes. Keep an eye on the pieces and remove when also golden brown and crispy.\",\"Place finished drumsticks on a tray or bowl lined with paper towel to soak up excess oil.\",\"Continue to fry your cauliflower in batches, allowing the oil to return to 220°C between batches.\",\"When you have fried all your cauliflower, whisk together your sauces.\",\"Toss the finished cauliflower in various sauces of choice, or simple dip wings dry.\"],\"imperial\":[\"Heat oven to 425°F and roast cauliflower in oven for 40 minutes, turning after 20 mins.\",\"\",\"\",\"\",\"\",\"\",\"\",\"If using a deep fryer, heat frying oil to 325°F.\",\"If using a deep pan, pour enough vegetable oil to measure 3 inches inside the pan.\",\"Cover with a lid and heat the oil over medium-high heat to 325°F.\",\"\",\"\",\"\",\"\",\"\",\"\",\"Continue to fry your cauliflower in batches, allowing the oil to return to 325°F between batches.\",\"\",\"\"]},\"ingredient_count\":11,\"serves\":4,\"course\":1,\"cuisine\":1,\"salty\":1,\"savory\":3,\"bitter\":0,\"sour\":0,\"spicy\":0,\"sweet\":1,\"description\":\"Additional Ingredients:\\r\\nPeanut or sunflower oil for frying\\r\\nBuffalo Sauce\\r\\nMaple Garlic Sauce\\r\\n\\r\\nWing Flavour Variations:\\r\\n\\r\\nFive-Alarm: Make classic buffalo sauce and add 1 tsp (5ml) cayenne and 1 tbsp (15ml) habanero hot sauce\\r\\nJerk: After frying wings, dust with dried garlic, onion and thyme and toss with a vegan jerk paste\\r\\nBBQ: Simple heat your favorite BBQ sauce on in a pan, and toss with wings\\r\\n\\r\\nOld Bay: Dredge in flour mixed with 4 tablespoons (60ml) Old Bay. Serve with lemon wedges\\r\\n\\r\\nJalapeno-Cheddar: Make classic buffalo sauce and add 1/2 cup chopped pickled jalapenos or banana peppers and 1 cup of your favourite vegan shredded cheddar\\r\\n\\r\\nSpicy Moroccan: to a pan add 1/4 cup (60ml) harissa , 1/4 cup (60ml) cider vinegar and heat. \\r\\nServe with 1 cup (245g) plain coconut yogurt mixed with 2 tbsp (60ml) olive oil and 2 tbsp (10 g)chopped mint.\",\"user_fav\":null,\"importance_val\":2,\"importance_text\":\"Poor\",\"macro_nutrient_totals\":null}'),
    jsonDecode(
        '{\"id\":937,\"title\":\"Oven Onion Rings\",\"images\":[\"https://dev-app.shae.ai/images/recipes/937/Oven-Onion-Rings-1493787363.jpg\"],\"prep_time\":60,\"cook_time\":30,\"instructions\":{\"metric\":[\"In a small bowl whisk egg with 15 ml of water.\",\"On a flat plate or shallow dish mix the dry ingredients, almond flour, cayenne, garlic salt, and pepper.\",\"Dip the onion rings individually into the egg, let excess run off.  Then place it in the dry mixture coating both sides, shake them off slightly.\",\"Lay all onion rings on a parchment-lined baking sheet.\",\"Lightly drizzle coconut oil onto rings, this is so you can have some crispness when baking.  You may choose not to bake them with the oil if you prefer.\",\"Bake onion rings for 15 minutes , pull baking sheet out and turn rings over and bake for an additional 15 minutes, until brown and crispy.\"],\"imperial\":[\"In a small bowl whisk egg with 1 tablespoon of water.\",\"\",\"\",\"\",\"\",\"\"]},\"ingredient_count\":7,\"serves\":6,\"course\":3,\"cuisine\":1,\"salty\":1,\"savory\":2,\"bitter\":0,\"sour\":0,\"spicy\":1,\"sweet\":0,\"description\":\"\",\"user_fav\":null,\"importance_val\":2,\"importance_text\":\"Poor\",\"macro_nutrient_totals\":null}')
  ];
  List<dynamic> get savedMealsSample => _savedMealsSample;
  set savedMealsSample(List<dynamic> value) {
    _savedMealsSample = value;
  }

  void addToSavedMealsSample(dynamic value) {
    savedMealsSample.add(value);
  }

  void removeFromSavedMealsSample(dynamic value) {
    savedMealsSample.remove(value);
  }

  void removeAtIndexFromSavedMealsSample(int index) {
    savedMealsSample.removeAt(index);
  }

  void updateSavedMealsSampleAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    savedMealsSample[index] = updateFn(_savedMealsSample[index]);
  }

  void insertAtIndexInSavedMealsSample(int index, dynamic value) {
    savedMealsSample.insert(index, value);
  }

  List<dynamic> _dashboardFoodList = [
    jsonDecode(
        '{\"label\":\"Food List\",\"items\":[{\"name\":\"Zucchini Noodles with Vegan Kale Pesto\"},{\"name\":\"Avocado\"},{\"name\":\"Avocado\"}]}')
  ];
  List<dynamic> get dashboardFoodList => _dashboardFoodList;
  set dashboardFoodList(List<dynamic> value) {
    _dashboardFoodList = value;
  }

  void addToDashboardFoodList(dynamic value) {
    dashboardFoodList.add(value);
  }

  void removeFromDashboardFoodList(dynamic value) {
    dashboardFoodList.remove(value);
  }

  void removeAtIndexFromDashboardFoodList(int index) {
    dashboardFoodList.removeAt(index);
  }

  void updateDashboardFoodListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    dashboardFoodList[index] = updateFn(_dashboardFoodList[index]);
  }

  void insertAtIndexInDashboardFoodList(int index, dynamic value) {
    dashboardFoodList.insert(index, value);
  }

  List<dynamic> _dashboardShoppingList = [
    jsonDecode(
        '{\"label\":\"Shopping List\",\"items\":[{\"name\":\"Zucchini Noodles with Vegan Kale Pesto\"},{\"name\":\"Avocado\"},{\"name\":\"Avocado\"}]}')
  ];
  List<dynamic> get dashboardShoppingList => _dashboardShoppingList;
  set dashboardShoppingList(List<dynamic> value) {
    _dashboardShoppingList = value;
  }

  void addToDashboardShoppingList(dynamic value) {
    dashboardShoppingList.add(value);
  }

  void removeFromDashboardShoppingList(dynamic value) {
    dashboardShoppingList.remove(value);
  }

  void removeAtIndexFromDashboardShoppingList(int index) {
    dashboardShoppingList.removeAt(index);
  }

  void updateDashboardShoppingListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    dashboardShoppingList[index] = updateFn(_dashboardShoppingList[index]);
  }

  void insertAtIndexInDashboardShoppingList(int index, dynamic value) {
    dashboardShoppingList.insert(index, value);
  }

  dynamic _foodDiaryCard = jsonDecode(
      '{\"percentage\":\"90\",\"status\":\"EXCELLENT & GREAT FOOD\"}');
  dynamic get foodDiaryCard => _foodDiaryCard;
  set foodDiaryCard(dynamic value) {
    _foodDiaryCard = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

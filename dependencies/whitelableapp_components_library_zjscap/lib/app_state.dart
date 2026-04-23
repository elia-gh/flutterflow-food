import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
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
      if (prefs.containsKey('ff_sampleFilterData')) {
        try {
          _sampleFilterData =
              jsonDecode(prefs.getString('ff_sampleFilterData') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  dynamic _testData = jsonDecode(
      '[{\"type\":\"Carbs\",\"percentage\":\"40%\"},{\"type\":\"Fats\",\"percentage\":\"40%\"},{\"type\":\"Protein\",\"percentage\":\"40%\"}]');
  dynamic get testData => _testData;
  set testData(dynamic value) {
    _testData = value;
  }

  bool _testRowData = false;
  bool get testRowData => _testRowData;
  set testRowData(bool value) {
    _testRowData = value;
  }

  List<String> _sampleDropdownData = ['1 small', '1 medium', '1 large'];
  List<String> get sampleDropdownData => _sampleDropdownData;
  set sampleDropdownData(List<String> value) {
    _sampleDropdownData = value;
  }

  void addToSampleDropdownData(String value) {
    sampleDropdownData.add(value);
  }

  void removeFromSampleDropdownData(String value) {
    sampleDropdownData.remove(value);
  }

  void removeAtIndexFromSampleDropdownData(int index) {
    sampleDropdownData.removeAt(index);
  }

  void updateSampleDropdownDataAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    sampleDropdownData[index] = updateFn(_sampleDropdownData[index]);
  }

  void insertAtIndexInSampleDropdownData(int index, String value) {
    sampleDropdownData.insert(index, value);
  }

  List<String> _sampleChipsValues = [
    'School',
    'Home',
    'Work',
    'Show',
    'Party',
    'Garage',
    'World',
    'Shoes',
    'Items',
    'HealthKit',
    'Large',
    'Medium',
    'Small',
    'Supermarket',
    'Hypermarket',
    'Cinema',
    'Watsons'
  ];
  List<String> get sampleChipsValues => _sampleChipsValues;
  set sampleChipsValues(List<String> value) {
    _sampleChipsValues = value;
  }

  void addToSampleChipsValues(String value) {
    sampleChipsValues.add(value);
  }

  void removeFromSampleChipsValues(String value) {
    sampleChipsValues.remove(value);
  }

  void removeAtIndexFromSampleChipsValues(int index) {
    sampleChipsValues.removeAt(index);
  }

  void updateSampleChipsValuesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    sampleChipsValues[index] = updateFn(_sampleChipsValues[index]);
  }

  void insertAtIndexInSampleChipsValues(int index, String value) {
    sampleChipsValues.insert(index, value);
  }

  List<String> _repsList = [
    '3 reps',
    '4 reps',
    '5 reps',
    '6 reps',
    '7 reps',
    '8 reps',
    '9 reps',
    '10 reps',
    '11 reps',
    '12 reps'
  ];
  List<String> get repsList => _repsList;
  set repsList(List<String> value) {
    _repsList = value;
  }

  void addToRepsList(String value) {
    repsList.add(value);
  }

  void removeFromRepsList(String value) {
    repsList.remove(value);
  }

  void removeAtIndexFromRepsList(int index) {
    repsList.removeAt(index);
  }

  void updateRepsListAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    repsList[index] = updateFn(_repsList[index]);
  }

  void insertAtIndexInRepsList(int index, String value) {
    repsList.insert(index, value);
  }

  List<String> _weightsList = [
    '90 lbs',
    '91 lbs',
    '92 lbs',
    '93 lbs',
    '94 lbs',
    '95 lbs',
    '96 lbs',
    '97 lbs',
    '98 lbs',
    '99 lbs',
    '100 lbs'
  ];
  List<String> get weightsList => _weightsList;
  set weightsList(List<String> value) {
    _weightsList = value;
  }

  void addToWeightsList(String value) {
    weightsList.add(value);
  }

  void removeFromWeightsList(String value) {
    weightsList.remove(value);
  }

  void removeAtIndexFromWeightsList(int index) {
    weightsList.removeAt(index);
  }

  void updateWeightsListAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    weightsList[index] = updateFn(_weightsList[index]);
  }

  void insertAtIndexInWeightsList(int index, String value) {
    weightsList.insert(index, value);
  }

  dynamic _testPlan = jsonDecode(
      '[{\"plan\":\"Upgrade Plan\",\"amount\":\"\$10\"},{\"plan\":\"Downgrade Plan\",\"amount\":\"\$5\"}]');
  dynamic get testPlan => _testPlan;
  set testPlan(dynamic value) {
    _testPlan = value;
  }

  List<String> _planOptions = ['Upgrade Plan', 'Downgrade Plan', 'Cancel Plan'];
  List<String> get planOptions => _planOptions;
  set planOptions(List<String> value) {
    _planOptions = value;
  }

  void addToPlanOptions(String value) {
    planOptions.add(value);
  }

  void removeFromPlanOptions(String value) {
    planOptions.remove(value);
  }

  void removeAtIndexFromPlanOptions(int index) {
    planOptions.removeAt(index);
  }

  void updatePlanOptionsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    planOptions[index] = updateFn(_planOptions[index]);
  }

  void insertAtIndexInPlanOptions(int index, String value) {
    planOptions.insert(index, value);
  }

  List<dynamic> _nutrientTest = [
    jsonDecode(
        '{\"key\":\"Sugar Sucrose Glucose Sugar Sucrose Glucose\",\"value\":\"73.54\"}'),
    jsonDecode('{\"key\":\"fiber\",\"value\":\"~\"}')
  ];
  List<dynamic> get nutrientTest => _nutrientTest;
  set nutrientTest(List<dynamic> value) {
    _nutrientTest = value;
  }

  void addToNutrientTest(dynamic value) {
    nutrientTest.add(value);
  }

  void removeFromNutrientTest(dynamic value) {
    nutrientTest.remove(value);
  }

  void removeAtIndexFromNutrientTest(int index) {
    nutrientTest.removeAt(index);
  }

  void updateNutrientTestAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    nutrientTest[index] = updateFn(_nutrientTest[index]);
  }

  void insertAtIndexInNutrientTest(int index, dynamic value) {
    nutrientTest.insert(index, value);
  }

  /// [
  ///   {
  ///     "category": "CATERGORY",
  ///     "items": [
  ///       {
  ///         "label": "Foods to Eat",
  ///         "value": "Foods to Eat"
  ///       },
  ///       {
  ///         "label": "Foods to Avoid",
  ///         "value": "Foods to Avoid"
  ///       },
  ///       {
  ///         "label": "Favorite Foods",
  ///         "value": "Favorite Foods"
  ///       },
  ///       {
  ///         "label": "All Foods",
  ///         "value": "All Foods"
  ///       },
  ///     ]
  ///   },
  ///   {
  ///     "category": "FOOD TYPE",
  ///     "items": [
  ///       {
  ///         "label": "Vegetables",
  ///         "value": "Vegetables"
  ///       },
  ///       {
  ///         "label": "Fruits",
  ///         "value": "Fruits"
  ///       },
  ///       {
  ///         "label": "Grains",
  ///         "value": "Grains"
  ///       },
  ///       {
  ///         "label": "Meats",
  ///         "value": "Meats"
  ///       },
  ///       {
  ///         "label": "Nuts",
  ///         "value": "Nuts"
  ///       },
  ///     ]
  ///   },
  /// ]
  dynamic _sampleFilterData = jsonDecode(
      '[{\"category\":\"Category\",\"items\":[{\"label\":\"Electronics\",\"value\":\"electronics\"},{\"label\":\"Clothing\",\"value\":\"clothing\"},{\"label\":\"Food & Beverages\",\"value\":\"food_beverages\"}]},{\"category\":\"Price Range\",\"items\":[{\"label\":\"₱0 - ₱500\",\"value\":\"0_500\"},{\"label\":\"₱501 - ₱1000\",\"value\":\"501_1000\"},{\"label\":\"₱1001+\",\"value\":\"1001_up\"}]},{\"category\":\"Brand\",\"items\":[{\"label\":\"Brand A\",\"value\":\"brand_a\"},{\"label\":\"Brand B\",\"value\":\"brand_b\"},{\"label\":\"Brand C\",\"value\":\"brand_c\"}]}]');
  dynamic get sampleFilterData => _sampleFilterData;
  set sampleFilterData(dynamic value) {
    _sampleFilterData = value;
    prefs.setString('ff_sampleFilterData', jsonEncode(value));
  }

  dynamic _mediaTestData = jsonDecode(
      '{\"title\":\"Daily Routine\",\"day\":\"1 of 30\",\"description_title\":\"Your Daily Routine\",\"description_text\":\"Each day during your Detox you\'ll have a simple schedule to flow for the day - just like the one below\",\"data\":[{\"title\":\"Daily Routine\",\"date\":\"July 02, 2025\",\"time\":\"06:26 PM\",\"description_title\":\"Your Daily Routine\",\"description_text\":\"Each day during your Detox you\'ll have a simple schedule to flow for the day - just like the one below\",\"attachment_type\":\"image\",\"attachment\":\"https://images.unsplash.com/photo-1512620230221-c041ac15d906?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8Y2FjdHVzfGVufDB8fHx8MTc1MDc1MjIyMnww&ixlib=rb-4.1.0&q=80&w=1080\"},{\"title\":\"Daily Routine\",\"date\":\"July 02, 2025\",\"time\":\"06:26 PM\",\"description_title\":\"Your Daily Routine\",\"description_text\":\"Each day during your Detox you\'ll have a simple schedule to flow for the day - just like the one below\",\"attachment_type\":\"video\",\"attachment\":\"https://ltpjwcgorvrfhbwyvhea.supabase.co/storage/v1/object/sign/attachments/chatrooms/42/Jwm5C_1741859070933000.mp4?token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1cmwiOiJhdHRhY2htZW50cy9jaGF0cm9vbXMvNDIvSndtNUNfMTc0MTg1OTA3MDkzMzAwMC5tcDQiLCJpYXQiOjE3NDE4NTkwNzMsImV4cCI6MTc3Mjg1OTA3M30.U09XUhfRS7MnsZ86H7YPloIcrne4WPnLvuouJ6L8B10\"},{\"title\":\"Daily Routine\",\"date\":\"July 02, 2025\",\"time\":\"06:26 PM\",\"description_title\":\"Your Daily Routine\",\"description_text\":\"Each day during your Detox you\'ll have a simple schedule to flow for the day - just like the one below\",\"attachment_type\":\"file\",\"attachment\":\"http://www.pdf995.com/samples/pdf.pdf\"},{\"title\":\"Daily Routine\",\"date\":\"July 02, 2025\",\"time\":\"06:26 PM\",\"description_title\":\"Your Daily Routine\",\"description_text\":\"Each day during your Detox you\'ll have a simple schedule to flow for the day - just like the one below\",\"attachment_type\":\"audio\",\"attachment\":\"https://filesamples.com/samples/audio/mp3/sample3.mp3\"},{\"title\":\"Daily Routine\",\"date\":\"July 02, 2025\",\"time\":\"06:26 PM\",\"description_title\":\"Your Daily Routine\",\"description_text\":\"Each day during your Detox you\'ll have a simple schedule to flow for the day - just like the one below\",\"attachment_type\":\"\",\"attachment\":\"\"}]}');
  dynamic get mediaTestData => _mediaTestData;
  set mediaTestData(dynamic value) {
    _mediaTestData = value;
  }

  dynamic _sampleList = jsonDecode(
      '[{\"name\":\"fitness\",\"value\":true},{\"name\":\"food\",\"value\":true},{\"name\":\"mind\",\"value\":true},{\"name\":\"motivation\",\"value\":true},{\"name\":\"sleep\",\"value\":true},{\"name\":\"wake\",\"value\":true}]');
  dynamic get sampleList => _sampleList;
  set sampleList(dynamic value) {
    _sampleList = value;
  }

  dynamic _sampleImagesData = jsonDecode(
      '{\"data\":[{\"image\":\"https://images.unsplash.com/photo-1512620230221-c041ac15d906?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8Y2FjdHVzfGVufDB8fHx8MTc1MDc1MjIyMnww&ixlib=rb-4.1.0&q=80&w=1080\"},{\"image\":\"https://images.unsplash.com/photo-1512620230221-c041ac15d906?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8Y2FjdHVzfGVufDB8fHx8MTc1MDc1MjIyMnww&ixlib=rb-4.1.0&q=80&w=1080\"},{\"image\":\"https://images.unsplash.com/photo-1512620230221-c041ac15d906?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8Y2FjdHVzfGVufDB8fHx8MTc1MDc1MjIyMnww&ixlib=rb-4.1.0&q=80&w=1080\"},{\"image\":\"https://images.unsplash.com/photo-1512620230221-c041ac15d906?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8Y2FjdHVzfGVufDB8fHx8MTc1MDc1MjIyMnww&ixlib=rb-4.1.0&q=80&w=1080\"}]}');
  dynamic get sampleImagesData => _sampleImagesData;
  set sampleImagesData(dynamic value) {
    _sampleImagesData = value;
  }

  dynamic _sampleFileNames = jsonDecode(
      '{\"data\":[{\"name\":\"test1.pdf\"},{\"name\":\"test2.pdf\"},{\"name\":\"test2.pdf\"}]}');
  dynamic get sampleFileNames => _sampleFileNames;
  set sampleFileNames(dynamic value) {
    _sampleFileNames = value;
  }

  List<String> _sampleSelection = [
    'Hello World1',
    'Hello World2',
    'Hello World3',
    'Hello World4',
    'Hello World5'
  ];
  List<String> get sampleSelection => _sampleSelection;
  set sampleSelection(List<String> value) {
    _sampleSelection = value;
  }

  void addToSampleSelection(String value) {
    sampleSelection.add(value);
  }

  void removeFromSampleSelection(String value) {
    sampleSelection.remove(value);
  }

  void removeAtIndexFromSampleSelection(int index) {
    sampleSelection.removeAt(index);
  }

  void updateSampleSelectionAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    sampleSelection[index] = updateFn(_sampleSelection[index]);
  }

  void insertAtIndexInSampleSelection(int index, String value) {
    sampleSelection.insert(index, value);
  }

  List<dynamic> _searchIngResult = [
    jsonDecode('{\"title\":\"Spinach\",\"status\":\"Excellent\"}'),
    jsonDecode('{\"title\":\"Pasta\",\"status\":\"Sometimes\"}')
  ];
  List<dynamic> get searchIngResult => _searchIngResult;
  set searchIngResult(List<dynamic> value) {
    _searchIngResult = value;
  }

  void addToSearchIngResult(dynamic value) {
    searchIngResult.add(value);
  }

  void removeFromSearchIngResult(dynamic value) {
    searchIngResult.remove(value);
  }

  void removeAtIndexFromSearchIngResult(int index) {
    searchIngResult.removeAt(index);
  }

  void updateSearchIngResultAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    searchIngResult[index] = updateFn(_searchIngResult[index]);
  }

  void insertAtIndexInSearchIngResult(int index, dynamic value) {
    searchIngResult.insert(index, value);
  }

  dynamic _sampleCycle = jsonDecode(
      '[{\"cycle_days\":29,\"range\":\"F1-F9\",\"daily_status\":[\"period\",\"period\",\"period\",\"period\",\"fertile_window\",\"fertile_window\",\"ovulation\",\"fertile_window\",\"fertile_window\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\"]},{\"cycle_days\":29,\"range\":\"F1-F9\",\"daily_status\":[\"period\",\"period\",\"period\",\"period\",\"fertile_window\",\"fertile_window\",\"ovulation\",\"fertile_window\",\"fertile_window\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\"]},{\"cycle_days\":29,\"range\":\"F1-F9\",\"daily_status\":[\"period\",\"period\",\"period\",\"fertile_window\",\"fertile_window\",\"ovulation\",\"fertile_window\",\"fertile_window\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\"]},{\"cycle_days\":29,\"range\":\"F1-F9\",\"daily_status\":[\"period\",\"period\",\"period\",\"period\",\"fertile_window\",\"fertile_window\",\"ovulation\",\"fertile_window\",\"fertile_window\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\",\"normal\"]}]');
  dynamic get sampleCycle => _sampleCycle;
  set sampleCycle(dynamic value) {
    _sampleCycle = value;
  }

  List<String> _cycle = [
    'period',
    'period',
    'light period',
    'light period',
    'light period',
    'normal',
    'normal',
    'normal',
    'normal',
    'normal',
    'normal',
    'normal',
    'normal',
    'normal',
    'normal',
    'normal'
  ];
  List<String> get cycle => _cycle;
  set cycle(List<String> value) {
    _cycle = value;
  }

  void addToCycle(String value) {
    cycle.add(value);
  }

  void removeFromCycle(String value) {
    cycle.remove(value);
  }

  void removeAtIndexFromCycle(int index) {
    cycle.removeAt(index);
  }

  void updateCycleAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    cycle[index] = updateFn(_cycle[index]);
  }

  void insertAtIndexInCycle(int index, String value) {
    cycle.insert(index, value);
  }

  List<dynamic> _trackMeasurementsList = [
    jsonDecode('{\"label\":\"Chest\",\"isSelected\":false}'),
    jsonDecode('{\"label\":\"Ribs\",\"isSelected\":false}'),
    jsonDecode('{\"label\":\"Waist\",\"isSelected\":false}')
  ];
  List<dynamic> get trackMeasurementsList => _trackMeasurementsList;
  set trackMeasurementsList(List<dynamic> value) {
    _trackMeasurementsList = value;
  }

  void addToTrackMeasurementsList(dynamic value) {
    trackMeasurementsList.add(value);
  }

  void removeFromTrackMeasurementsList(dynamic value) {
    trackMeasurementsList.remove(value);
  }

  void removeAtIndexFromTrackMeasurementsList(int index) {
    trackMeasurementsList.removeAt(index);
  }

  void updateTrackMeasurementsListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    trackMeasurementsList[index] = updateFn(_trackMeasurementsList[index]);
  }

  void insertAtIndexInTrackMeasurementsList(int index, dynamic value) {
    trackMeasurementsList.insert(index, value);
  }

  String _authToken =
      'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImZlY2Q5ZTQyOTFmYjJiMGQ3OTY1ZjgxODBmMTkyOGUxOGE3Zjk4NzA5ZWNmMGU1MTkzNWU4ZjRlOGVmNjY0OTkzYjM1YzVmNzU5MzJlZThmIn0.eyJhdWQiOiIzMCIsImp0aSI6ImZlY2Q5ZTQyOTFmYjJiMGQ3OTY1ZjgxODBmMTkyOGUxOGE3Zjk4NzA5ZWNmMGU1MTkzNWU4ZjRlOGVmNjY0OTkzYjM1YzVmNzU5MzJlZThmIiwiaWF0IjoxNzU5OTEwOTU5LCJuYmYiOjE3NTk5MTA5NTksImV4cCI6MTc5MTQ0Njk1OCwic3ViIjoiMjY4NDAyIiwic2NvcGVzIjpbXX0.lbT8dvUmD07gO_oR6nGOkZrCkc-9Fr-LbQpRsO4MYzM2JCyGXOa07tyD_5T1QHwGnbQQFvhYRKg8bKdVjo0SLAPNeYRuaFWOUA34tFPWA5yqH1qtR1YzYxvxxw3g95tKTO_udF7S94O4J0mhTxcoQEDz7oI-rE4tbUy_MJYcF7C0_lwLQ_efbQM6xP8fslCasUsqGn5sjb3z__MT-WhNRawoja1kzH-nHJyAjNGpsowR606KhUiI2YqBlhHO0W4R-mf-p5bfzwMx39wRyt6CDSYX1e_CJmASpgEYF3gCTlkhHQmtfWCwoMvPjB2GwG5G2YKxj80T4eQgEZZnnn74o8fmkZw5a55egfEibgKOSb0hCcOLTVcpxeWOjeBbTHHpwfjKptwivA7ZEEG2sShkZ649lrhr6OBxBBy7Oz1VBbzRuthj0Vx_EYZGNtqYt1yH-OleErzzoktkQVvLtYSNe-A8ajgEEtDTXQkGWPQ33p8WAtXX9AqFxFVOvScWh-vLrxDv9EXEDALtBJ8GYn7dgB3-rr5Q5z1Cy_QKnmEOQuYbf4eoS_kdT8hs9ihyJMWIoQlQS5puJibn4nXPuQC4-kkZlrNSzyaaoTaOgmKxJLrMepgm633ik-MNKNB50_LD7gde7wIhN7-f_s9zIn084pyFiCneuvgORVKJ549sJSA';
  String get authToken => _authToken;
  set authToken(String value) {
    _authToken = value;
  }

  String _baseURL = 'https://api.shae.ai';
  String get baseURL => _baseURL;
  set baseURL(String value) {
    _baseURL = value;
  }

  String _baseURL2 = 'https://api2.shae.ai';
  String get baseURL2 => _baseURL2;
  set baseURL2(String value) {
    _baseURL2 = value;
  }

  String _appToken =
      'egw9bnSf8TYwruUU0wlf0OAn689fgbEk5OKVFvhRnTu3vwSnheHuXD3N1iMi6RGzIcSAktKQGV1ndXJ4Nsp7FcUD2GndJ68dKoybchEF8HQ3rKoYmunZJIUe44hwryuP4Sr5Iecv3Hgi2zGmWryZCbHWpHg';
  String get appToken => _appToken;
  set appToken(String value) {
    _appToken = value;
  }

  String _app = 'shae';
  String get app => _app;
  set app(String value) {
    _app = value;
  }

  String _version = 'v1';
  String get version => _version;
  set version(String value) {
    _version = value;
  }

  List<dynamic> _testActionsItems = [
    jsonDecode(
        '{\"title\":\"Smash Today’s HIIT Workout\",\"description\":\"3-session-per-week high-intensity interval training...\",\"buttonType\":\"text\",\"buttonLabel\":\"Start >\"}'),
    jsonDecode(
        '{\"title\":\"Get the “Nitrate Booster” supplement\",\"description\":\"A single dose of beetroot-derived nitrate...\",\"buttonType\":\"pill\",\"buttonLabel\":\"Purchase\"}'),
    jsonDecode(
        '{\"title\":\"Use a Respiratory-Muscle Trainer\",\"description\":\"Hand-held inspiratory/expiratory devices...\",\"buttonType\":\"pill\",\"buttonLabel\":\"Browse\"}'),
    jsonDecode(
        '{\"title\":\"Take an Iron-Status Panel\",\"description\":\"Low ferritin or hemoglobin can cap oxygen-carrying capacity...\",\"buttonType\":\"pill\",\"buttonLabel\":\"Order Test\"}'),
    jsonDecode(
        '{\"title\":\"Do Your Daily Inspiratory-muscle Training\",\"description\":\"IMT strengthens your diaphragm...\",\"buttonType\":\"text\",\"buttonLabel\":\"More >\"}')
  ];
  List<dynamic> get testActionsItems => _testActionsItems;
  set testActionsItems(List<dynamic> value) {
    _testActionsItems = value;
  }

  void addToTestActionsItems(dynamic value) {
    testActionsItems.add(value);
  }

  void removeFromTestActionsItems(dynamic value) {
    testActionsItems.remove(value);
  }

  void removeAtIndexFromTestActionsItems(int index) {
    testActionsItems.removeAt(index);
  }

  void updateTestActionsItemsAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    testActionsItems[index] = updateFn(_testActionsItems[index]);
  }

  void insertAtIndexInTestActionsItems(int index, dynamic value) {
    testActionsItems.insert(index, value);
  }

  List<dynamic> _testRatingItems = [
    jsonDecode(
        '{\"id\":1,\"label\":\"Add a recent spirometry (lung-function) report\",\"subLabel\":\"Upload a spirometry report taken within the last 12 months.\"}'),
    jsonDecode(
        '{\"id\":2,\"label\":\"Sync wearable VO₂/HR data for 14 days\",\"subLabel\":\"Keep your wearables synced for 14 consecutive days.\"}'),
    jsonDecode(
        '{\"id\":3,\"label\":\"Add a haemoglobin / CBC lab\",\"subLabel\":\"Get a complete blood count (CBC) or point-of-care haemoglobin check.\"}'),
    jsonDecode(
        '{\"id\":4,\"label\":\"Book your follow-up CPET\",\"subLabel\":\"Repeat the same protocol and upload the new report.\"}')
  ];
  List<dynamic> get testRatingItems => _testRatingItems;
  set testRatingItems(List<dynamic> value) {
    _testRatingItems = value;
  }

  void addToTestRatingItems(dynamic value) {
    testRatingItems.add(value);
  }

  void removeFromTestRatingItems(dynamic value) {
    testRatingItems.remove(value);
  }

  void removeAtIndexFromTestRatingItems(int index) {
    testRatingItems.removeAt(index);
  }

  void updateTestRatingItemsAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    testRatingItems[index] = updateFn(_testRatingItems[index]);
  }

  void insertAtIndexInTestRatingItems(int index, dynamic value) {
    testRatingItems.insert(index, value);
  }

  dynamic _chartData = jsonDecode('null');
  dynamic get chartData => _chartData;
  set chartData(dynamic value) {
    _chartData = value;
  }

  List<dynamic> _TestResultList = [
    jsonDecode(
        '{\"id\":\"cpet_sample_01\",\"thumbnailUrl\":\"https://your-cdn.com/images/sample_cpet.png\",\"title\":\"SAMPLE CPET RESULT\",\"subtitle\":\"Full Report\",\"action\":{\"type\":\"navigate\",\"target\":\"cpetReportScreen\"}}'),
    jsonDecode(
        '{\"id\":\"cpet_sample_02\",\"thumbnailUrl\":\"https://your-cdn.com/images/sample_cpet_2.png\",\"title\":\"ADVANCED CPET\",\"subtitle\":\"Performance Summary\",\"action\":{\"type\":\"navigate\",\"target\":\"advancedCpetScreen\"}}'),
    jsonDecode(
        '{\"id\":\"cpet_sample_03\",\"thumbnailUrl\":\"https://your-cdn.com/images/sample_cpet_3.png\",\"title\":\"CPET + METRICS\",\"subtitle\":\"Detailed Report\",\"action\":{\"type\":\"navigate\",\"target\":\"metricsDetailScreen\"}}')
  ];
  List<dynamic> get TestResultList => _TestResultList;
  set TestResultList(List<dynamic> value) {
    _TestResultList = value;
  }

  void addToTestResultList(dynamic value) {
    TestResultList.add(value);
  }

  void removeFromTestResultList(dynamic value) {
    TestResultList.remove(value);
  }

  void removeAtIndexFromTestResultList(int index) {
    TestResultList.removeAt(index);
  }

  void updateTestResultListAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    TestResultList[index] = updateFn(_TestResultList[index]);
  }

  void insertAtIndexInTestResultList(int index, dynamic value) {
    TestResultList.insert(index, value);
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

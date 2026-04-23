// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CarbsStruct extends BaseStruct {
  CarbsStruct({
    String? carbs,
    String? fiber,
    String? starch,
    String? sugar,
    String? sugarSucrose,
    String? sugarGlucoseDextrose,
    String? sugarFructose,
    String? sugarLactose,
    String? sugarMaltose,
    String? sugarGalactose,
  })  : _carbs = carbs,
        _fiber = fiber,
        _starch = starch,
        _sugar = sugar,
        _sugarSucrose = sugarSucrose,
        _sugarGlucoseDextrose = sugarGlucoseDextrose,
        _sugarFructose = sugarFructose,
        _sugarLactose = sugarLactose,
        _sugarMaltose = sugarMaltose,
        _sugarGalactose = sugarGalactose;

  // "carbs" field.
  String? _carbs;
  String get carbs => _carbs ?? '';
  set carbs(String? val) => _carbs = val;

  bool hasCarbs() => _carbs != null;

  // "fiber" field.
  String? _fiber;
  String get fiber => _fiber ?? '';
  set fiber(String? val) => _fiber = val;

  bool hasFiber() => _fiber != null;

  // "starch" field.
  String? _starch;
  String get starch => _starch ?? '';
  set starch(String? val) => _starch = val;

  bool hasStarch() => _starch != null;

  // "sugar" field.
  String? _sugar;
  String get sugar => _sugar ?? '';
  set sugar(String? val) => _sugar = val;

  bool hasSugar() => _sugar != null;

  // "sugar_sucrose" field.
  String? _sugarSucrose;
  String get sugarSucrose => _sugarSucrose ?? '';
  set sugarSucrose(String? val) => _sugarSucrose = val;

  bool hasSugarSucrose() => _sugarSucrose != null;

  // "sugar_glucose_dextrose" field.
  String? _sugarGlucoseDextrose;
  String get sugarGlucoseDextrose => _sugarGlucoseDextrose ?? '';
  set sugarGlucoseDextrose(String? val) => _sugarGlucoseDextrose = val;

  bool hasSugarGlucoseDextrose() => _sugarGlucoseDextrose != null;

  // "sugar_fructose" field.
  String? _sugarFructose;
  String get sugarFructose => _sugarFructose ?? '';
  set sugarFructose(String? val) => _sugarFructose = val;

  bool hasSugarFructose() => _sugarFructose != null;

  // "sugar_lactose" field.
  String? _sugarLactose;
  String get sugarLactose => _sugarLactose ?? '';
  set sugarLactose(String? val) => _sugarLactose = val;

  bool hasSugarLactose() => _sugarLactose != null;

  // "sugar_maltose" field.
  String? _sugarMaltose;
  String get sugarMaltose => _sugarMaltose ?? '';
  set sugarMaltose(String? val) => _sugarMaltose = val;

  bool hasSugarMaltose() => _sugarMaltose != null;

  // "sugar_galactose" field.
  String? _sugarGalactose;
  String get sugarGalactose => _sugarGalactose ?? '';
  set sugarGalactose(String? val) => _sugarGalactose = val;

  bool hasSugarGalactose() => _sugarGalactose != null;

  static CarbsStruct fromMap(Map<String, dynamic> data) => CarbsStruct(
        carbs: data['carbs'] as String?,
        fiber: data['fiber'] as String?,
        starch: data['starch'] as String?,
        sugar: data['sugar'] as String?,
        sugarSucrose: data['sugar_sucrose'] as String?,
        sugarGlucoseDextrose: data['sugar_glucose_dextrose'] as String?,
        sugarFructose: data['sugar_fructose'] as String?,
        sugarLactose: data['sugar_lactose'] as String?,
        sugarMaltose: data['sugar_maltose'] as String?,
        sugarGalactose: data['sugar_galactose'] as String?,
      );

  static CarbsStruct? maybeFromMap(dynamic data) =>
      data is Map ? CarbsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'carbs': _carbs,
        'fiber': _fiber,
        'starch': _starch,
        'sugar': _sugar,
        'sugar_sucrose': _sugarSucrose,
        'sugar_glucose_dextrose': _sugarGlucoseDextrose,
        'sugar_fructose': _sugarFructose,
        'sugar_lactose': _sugarLactose,
        'sugar_maltose': _sugarMaltose,
        'sugar_galactose': _sugarGalactose,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'carbs': serializeParam(
          _carbs,
          ParamType.String,
        ),
        'fiber': serializeParam(
          _fiber,
          ParamType.String,
        ),
        'starch': serializeParam(
          _starch,
          ParamType.String,
        ),
        'sugar': serializeParam(
          _sugar,
          ParamType.String,
        ),
        'sugar_sucrose': serializeParam(
          _sugarSucrose,
          ParamType.String,
        ),
        'sugar_glucose_dextrose': serializeParam(
          _sugarGlucoseDextrose,
          ParamType.String,
        ),
        'sugar_fructose': serializeParam(
          _sugarFructose,
          ParamType.String,
        ),
        'sugar_lactose': serializeParam(
          _sugarLactose,
          ParamType.String,
        ),
        'sugar_maltose': serializeParam(
          _sugarMaltose,
          ParamType.String,
        ),
        'sugar_galactose': serializeParam(
          _sugarGalactose,
          ParamType.String,
        ),
      }.withoutNulls;

  static CarbsStruct fromSerializableMap(Map<String, dynamic> data) =>
      CarbsStruct(
        carbs: deserializeParam(
          data['carbs'],
          ParamType.String,
          false,
        ),
        fiber: deserializeParam(
          data['fiber'],
          ParamType.String,
          false,
        ),
        starch: deserializeParam(
          data['starch'],
          ParamType.String,
          false,
        ),
        sugar: deserializeParam(
          data['sugar'],
          ParamType.String,
          false,
        ),
        sugarSucrose: deserializeParam(
          data['sugar_sucrose'],
          ParamType.String,
          false,
        ),
        sugarGlucoseDextrose: deserializeParam(
          data['sugar_glucose_dextrose'],
          ParamType.String,
          false,
        ),
        sugarFructose: deserializeParam(
          data['sugar_fructose'],
          ParamType.String,
          false,
        ),
        sugarLactose: deserializeParam(
          data['sugar_lactose'],
          ParamType.String,
          false,
        ),
        sugarMaltose: deserializeParam(
          data['sugar_maltose'],
          ParamType.String,
          false,
        ),
        sugarGalactose: deserializeParam(
          data['sugar_galactose'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CarbsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CarbsStruct &&
        carbs == other.carbs &&
        fiber == other.fiber &&
        starch == other.starch &&
        sugar == other.sugar &&
        sugarSucrose == other.sugarSucrose &&
        sugarGlucoseDextrose == other.sugarGlucoseDextrose &&
        sugarFructose == other.sugarFructose &&
        sugarLactose == other.sugarLactose &&
        sugarMaltose == other.sugarMaltose &&
        sugarGalactose == other.sugarGalactose;
  }

  @override
  int get hashCode => const ListEquality().hash([
        carbs,
        fiber,
        starch,
        sugar,
        sugarSucrose,
        sugarGlucoseDextrose,
        sugarFructose,
        sugarLactose,
        sugarMaltose,
        sugarGalactose
      ]);
}

CarbsStruct createCarbsStruct({
  String? carbs,
  String? fiber,
  String? starch,
  String? sugar,
  String? sugarSucrose,
  String? sugarGlucoseDextrose,
  String? sugarFructose,
  String? sugarLactose,
  String? sugarMaltose,
  String? sugarGalactose,
}) =>
    CarbsStruct(
      carbs: carbs,
      fiber: fiber,
      starch: starch,
      sugar: sugar,
      sugarSucrose: sugarSucrose,
      sugarGlucoseDextrose: sugarGlucoseDextrose,
      sugarFructose: sugarFructose,
      sugarLactose: sugarLactose,
      sugarMaltose: sugarMaltose,
      sugarGalactose: sugarGalactose,
    );

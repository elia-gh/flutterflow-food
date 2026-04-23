// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VitaminsStruct extends BaseStruct {
  VitaminsStruct({
    String? vitaminA,
    String? vitaminC,
    String? vitaminD,
    String? vitaminE,
    String? vitaminK,
    String? vitaminB1,
    String? vitaminB2,
    String? vitaminB3,
    String? vitaminB5,
    String? vitaminB6,
    String? vitaminB7,
    String? vitaminB9,
    String? vitaminB12,
    String? vitaminB17,
  })  : _vitaminA = vitaminA,
        _vitaminC = vitaminC,
        _vitaminD = vitaminD,
        _vitaminE = vitaminE,
        _vitaminK = vitaminK,
        _vitaminB1 = vitaminB1,
        _vitaminB2 = vitaminB2,
        _vitaminB3 = vitaminB3,
        _vitaminB5 = vitaminB5,
        _vitaminB6 = vitaminB6,
        _vitaminB7 = vitaminB7,
        _vitaminB9 = vitaminB9,
        _vitaminB12 = vitaminB12,
        _vitaminB17 = vitaminB17;

  // "vitamin_a" field.
  String? _vitaminA;
  String get vitaminA => _vitaminA ?? '';
  set vitaminA(String? val) => _vitaminA = val;

  bool hasVitaminA() => _vitaminA != null;

  // "vitamin_c" field.
  String? _vitaminC;
  String get vitaminC => _vitaminC ?? '';
  set vitaminC(String? val) => _vitaminC = val;

  bool hasVitaminC() => _vitaminC != null;

  // "vitamin_d" field.
  String? _vitaminD;
  String get vitaminD => _vitaminD ?? '';
  set vitaminD(String? val) => _vitaminD = val;

  bool hasVitaminD() => _vitaminD != null;

  // "vitamin_e" field.
  String? _vitaminE;
  String get vitaminE => _vitaminE ?? '';
  set vitaminE(String? val) => _vitaminE = val;

  bool hasVitaminE() => _vitaminE != null;

  // "vitamin_k" field.
  String? _vitaminK;
  String get vitaminK => _vitaminK ?? '';
  set vitaminK(String? val) => _vitaminK = val;

  bool hasVitaminK() => _vitaminK != null;

  // "vitamin_b1" field.
  String? _vitaminB1;
  String get vitaminB1 => _vitaminB1 ?? '';
  set vitaminB1(String? val) => _vitaminB1 = val;

  bool hasVitaminB1() => _vitaminB1 != null;

  // "vitamin_b2" field.
  String? _vitaminB2;
  String get vitaminB2 => _vitaminB2 ?? '';
  set vitaminB2(String? val) => _vitaminB2 = val;

  bool hasVitaminB2() => _vitaminB2 != null;

  // "vitamin_b3" field.
  String? _vitaminB3;
  String get vitaminB3 => _vitaminB3 ?? '';
  set vitaminB3(String? val) => _vitaminB3 = val;

  bool hasVitaminB3() => _vitaminB3 != null;

  // "vitamin_b5" field.
  String? _vitaminB5;
  String get vitaminB5 => _vitaminB5 ?? '';
  set vitaminB5(String? val) => _vitaminB5 = val;

  bool hasVitaminB5() => _vitaminB5 != null;

  // "vitamin_b6" field.
  String? _vitaminB6;
  String get vitaminB6 => _vitaminB6 ?? '';
  set vitaminB6(String? val) => _vitaminB6 = val;

  bool hasVitaminB6() => _vitaminB6 != null;

  // "vitamin_b7" field.
  String? _vitaminB7;
  String get vitaminB7 => _vitaminB7 ?? '';
  set vitaminB7(String? val) => _vitaminB7 = val;

  bool hasVitaminB7() => _vitaminB7 != null;

  // "vitamin_b9" field.
  String? _vitaminB9;
  String get vitaminB9 => _vitaminB9 ?? '';
  set vitaminB9(String? val) => _vitaminB9 = val;

  bool hasVitaminB9() => _vitaminB9 != null;

  // "vitamin_b12" field.
  String? _vitaminB12;
  String get vitaminB12 => _vitaminB12 ?? '';
  set vitaminB12(String? val) => _vitaminB12 = val;

  bool hasVitaminB12() => _vitaminB12 != null;

  // "vitamin_b17" field.
  String? _vitaminB17;
  String get vitaminB17 => _vitaminB17 ?? '';
  set vitaminB17(String? val) => _vitaminB17 = val;

  bool hasVitaminB17() => _vitaminB17 != null;

  static VitaminsStruct fromMap(Map<String, dynamic> data) => VitaminsStruct(
        vitaminA: data['vitamin_a'] as String?,
        vitaminC: data['vitamin_c'] as String?,
        vitaminD: data['vitamin_d'] as String?,
        vitaminE: data['vitamin_e'] as String?,
        vitaminK: data['vitamin_k'] as String?,
        vitaminB1: data['vitamin_b1'] as String?,
        vitaminB2: data['vitamin_b2'] as String?,
        vitaminB3: data['vitamin_b3'] as String?,
        vitaminB5: data['vitamin_b5'] as String?,
        vitaminB6: data['vitamin_b6'] as String?,
        vitaminB7: data['vitamin_b7'] as String?,
        vitaminB9: data['vitamin_b9'] as String?,
        vitaminB12: data['vitamin_b12'] as String?,
        vitaminB17: data['vitamin_b17'] as String?,
      );

  static VitaminsStruct? maybeFromMap(dynamic data) =>
      data is Map ? VitaminsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'vitamin_a': _vitaminA,
        'vitamin_c': _vitaminC,
        'vitamin_d': _vitaminD,
        'vitamin_e': _vitaminE,
        'vitamin_k': _vitaminK,
        'vitamin_b1': _vitaminB1,
        'vitamin_b2': _vitaminB2,
        'vitamin_b3': _vitaminB3,
        'vitamin_b5': _vitaminB5,
        'vitamin_b6': _vitaminB6,
        'vitamin_b7': _vitaminB7,
        'vitamin_b9': _vitaminB9,
        'vitamin_b12': _vitaminB12,
        'vitamin_b17': _vitaminB17,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'vitamin_a': serializeParam(
          _vitaminA,
          ParamType.String,
        ),
        'vitamin_c': serializeParam(
          _vitaminC,
          ParamType.String,
        ),
        'vitamin_d': serializeParam(
          _vitaminD,
          ParamType.String,
        ),
        'vitamin_e': serializeParam(
          _vitaminE,
          ParamType.String,
        ),
        'vitamin_k': serializeParam(
          _vitaminK,
          ParamType.String,
        ),
        'vitamin_b1': serializeParam(
          _vitaminB1,
          ParamType.String,
        ),
        'vitamin_b2': serializeParam(
          _vitaminB2,
          ParamType.String,
        ),
        'vitamin_b3': serializeParam(
          _vitaminB3,
          ParamType.String,
        ),
        'vitamin_b5': serializeParam(
          _vitaminB5,
          ParamType.String,
        ),
        'vitamin_b6': serializeParam(
          _vitaminB6,
          ParamType.String,
        ),
        'vitamin_b7': serializeParam(
          _vitaminB7,
          ParamType.String,
        ),
        'vitamin_b9': serializeParam(
          _vitaminB9,
          ParamType.String,
        ),
        'vitamin_b12': serializeParam(
          _vitaminB12,
          ParamType.String,
        ),
        'vitamin_b17': serializeParam(
          _vitaminB17,
          ParamType.String,
        ),
      }.withoutNulls;

  static VitaminsStruct fromSerializableMap(Map<String, dynamic> data) =>
      VitaminsStruct(
        vitaminA: deserializeParam(
          data['vitamin_a'],
          ParamType.String,
          false,
        ),
        vitaminC: deserializeParam(
          data['vitamin_c'],
          ParamType.String,
          false,
        ),
        vitaminD: deserializeParam(
          data['vitamin_d'],
          ParamType.String,
          false,
        ),
        vitaminE: deserializeParam(
          data['vitamin_e'],
          ParamType.String,
          false,
        ),
        vitaminK: deserializeParam(
          data['vitamin_k'],
          ParamType.String,
          false,
        ),
        vitaminB1: deserializeParam(
          data['vitamin_b1'],
          ParamType.String,
          false,
        ),
        vitaminB2: deserializeParam(
          data['vitamin_b2'],
          ParamType.String,
          false,
        ),
        vitaminB3: deserializeParam(
          data['vitamin_b3'],
          ParamType.String,
          false,
        ),
        vitaminB5: deserializeParam(
          data['vitamin_b5'],
          ParamType.String,
          false,
        ),
        vitaminB6: deserializeParam(
          data['vitamin_b6'],
          ParamType.String,
          false,
        ),
        vitaminB7: deserializeParam(
          data['vitamin_b7'],
          ParamType.String,
          false,
        ),
        vitaminB9: deserializeParam(
          data['vitamin_b9'],
          ParamType.String,
          false,
        ),
        vitaminB12: deserializeParam(
          data['vitamin_b12'],
          ParamType.String,
          false,
        ),
        vitaminB17: deserializeParam(
          data['vitamin_b17'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'VitaminsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is VitaminsStruct &&
        vitaminA == other.vitaminA &&
        vitaminC == other.vitaminC &&
        vitaminD == other.vitaminD &&
        vitaminE == other.vitaminE &&
        vitaminK == other.vitaminK &&
        vitaminB1 == other.vitaminB1 &&
        vitaminB2 == other.vitaminB2 &&
        vitaminB3 == other.vitaminB3 &&
        vitaminB5 == other.vitaminB5 &&
        vitaminB6 == other.vitaminB6 &&
        vitaminB7 == other.vitaminB7 &&
        vitaminB9 == other.vitaminB9 &&
        vitaminB12 == other.vitaminB12 &&
        vitaminB17 == other.vitaminB17;
  }

  @override
  int get hashCode => const ListEquality().hash([
        vitaminA,
        vitaminC,
        vitaminD,
        vitaminE,
        vitaminK,
        vitaminB1,
        vitaminB2,
        vitaminB3,
        vitaminB5,
        vitaminB6,
        vitaminB7,
        vitaminB9,
        vitaminB12,
        vitaminB17
      ]);
}

VitaminsStruct createVitaminsStruct({
  String? vitaminA,
  String? vitaminC,
  String? vitaminD,
  String? vitaminE,
  String? vitaminK,
  String? vitaminB1,
  String? vitaminB2,
  String? vitaminB3,
  String? vitaminB5,
  String? vitaminB6,
  String? vitaminB7,
  String? vitaminB9,
  String? vitaminB12,
  String? vitaminB17,
}) =>
    VitaminsStruct(
      vitaminA: vitaminA,
      vitaminC: vitaminC,
      vitaminD: vitaminD,
      vitaminE: vitaminE,
      vitaminK: vitaminK,
      vitaminB1: vitaminB1,
      vitaminB2: vitaminB2,
      vitaminB3: vitaminB3,
      vitaminB5: vitaminB5,
      vitaminB6: vitaminB6,
      vitaminB7: vitaminB7,
      vitaminB9: vitaminB9,
      vitaminB12: vitaminB12,
      vitaminB17: vitaminB17,
    );

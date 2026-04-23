// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CommonStruct extends BaseStruct {
  CommonStruct({
    String? kcal,
    String? glutenContent,
  })  : _kcal = kcal,
        _glutenContent = glutenContent;

  // "kcal" field.
  String? _kcal;
  String get kcal => _kcal ?? '';
  set kcal(String? val) => _kcal = val;

  bool hasKcal() => _kcal != null;

  // "gluten_content" field.
  String? _glutenContent;
  String get glutenContent => _glutenContent ?? '';
  set glutenContent(String? val) => _glutenContent = val;

  bool hasGlutenContent() => _glutenContent != null;

  static CommonStruct fromMap(Map<String, dynamic> data) => CommonStruct(
        kcal: data['kcal'] as String?,
        glutenContent: data['gluten_content'] as String?,
      );

  static CommonStruct? maybeFromMap(dynamic data) =>
      data is Map ? CommonStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'kcal': _kcal,
        'gluten_content': _glutenContent,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'kcal': serializeParam(
          _kcal,
          ParamType.String,
        ),
        'gluten_content': serializeParam(
          _glutenContent,
          ParamType.String,
        ),
      }.withoutNulls;

  static CommonStruct fromSerializableMap(Map<String, dynamic> data) =>
      CommonStruct(
        kcal: deserializeParam(
          data['kcal'],
          ParamType.String,
          false,
        ),
        glutenContent: deserializeParam(
          data['gluten_content'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CommonStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CommonStruct &&
        kcal == other.kcal &&
        glutenContent == other.glutenContent;
  }

  @override
  int get hashCode => const ListEquality().hash([kcal, glutenContent]);
}

CommonStruct createCommonStruct({
  String? kcal,
  String? glutenContent,
}) =>
    CommonStruct(
      kcal: kcal,
      glutenContent: glutenContent,
    );

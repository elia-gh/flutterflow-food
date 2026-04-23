// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class WhytextStruct extends BaseStruct {
  WhytextStruct({
    String? ref,
    String? code,
    String? text,
  })  : _ref = ref,
        _code = code,
        _text = text;

  // "ref" field.
  String? _ref;
  String get ref => _ref ?? '';
  set ref(String? val) => _ref = val;

  bool hasRef() => _ref != null;

  // "code" field.
  String? _code;
  String get code => _code ?? '';
  set code(String? val) => _code = val;

  bool hasCode() => _code != null;

  // "text" field.
  String? _text;
  String get text => _text ?? '';
  set text(String? val) => _text = val;

  bool hasText() => _text != null;

  static WhytextStruct fromMap(Map<String, dynamic> data) => WhytextStruct(
        ref: data['ref'] as String?,
        code: data['code'] as String?,
        text: data['text'] as String?,
      );

  static WhytextStruct? maybeFromMap(dynamic data) =>
      data is Map ? WhytextStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'ref': _ref,
        'code': _code,
        'text': _text,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'ref': serializeParam(
          _ref,
          ParamType.String,
        ),
        'code': serializeParam(
          _code,
          ParamType.String,
        ),
        'text': serializeParam(
          _text,
          ParamType.String,
        ),
      }.withoutNulls;

  static WhytextStruct fromSerializableMap(Map<String, dynamic> data) =>
      WhytextStruct(
        ref: deserializeParam(
          data['ref'],
          ParamType.String,
          false,
        ),
        code: deserializeParam(
          data['code'],
          ParamType.String,
          false,
        ),
        text: deserializeParam(
          data['text'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'WhytextStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is WhytextStruct &&
        ref == other.ref &&
        code == other.code &&
        text == other.text;
  }

  @override
  int get hashCode => const ListEquality().hash([ref, code, text]);
}

WhytextStruct createWhytextStruct({
  String? ref,
  String? code,
  String? text,
}) =>
    WhytextStruct(
      ref: ref,
      code: code,
      text: text,
    );

// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ActivityStruct extends BaseStruct {
  ActivityStruct({
    String? activity,
    int? from,
    int? til,
    String? text,
    String? color,
    String? name,
    String? fromNum,
    String? tilNum,
    String? fromFormatted,
    String? tilFormatted,
    String? hex,
    int? diff,
  })  : _activity = activity,
        _from = from,
        _til = til,
        _text = text,
        _color = color,
        _name = name,
        _fromNum = fromNum,
        _tilNum = tilNum,
        _fromFormatted = fromFormatted,
        _tilFormatted = tilFormatted,
        _hex = hex,
        _diff = diff;

  // "activity" field.
  String? _activity;
  String get activity => _activity ?? '';
  set activity(String? val) => _activity = val;

  bool hasActivity() => _activity != null;

  // "from" field.
  int? _from;
  int get from => _from ?? 0;
  set from(int? val) => _from = val;

  void incrementFrom(int amount) => from = from + amount;

  bool hasFrom() => _from != null;

  // "til" field.
  int? _til;
  int get til => _til ?? 0;
  set til(int? val) => _til = val;

  void incrementTil(int amount) => til = til + amount;

  bool hasTil() => _til != null;

  // "text" field.
  String? _text;
  String get text => _text ?? '';
  set text(String? val) => _text = val;

  bool hasText() => _text != null;

  // "color" field.
  String? _color;
  String get color => _color ?? '';
  set color(String? val) => _color = val;

  bool hasColor() => _color != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "from_num" field.
  String? _fromNum;
  String get fromNum => _fromNum ?? '';
  set fromNum(String? val) => _fromNum = val;

  bool hasFromNum() => _fromNum != null;

  // "til_num" field.
  String? _tilNum;
  String get tilNum => _tilNum ?? '';
  set tilNum(String? val) => _tilNum = val;

  bool hasTilNum() => _tilNum != null;

  // "from_formatted" field.
  String? _fromFormatted;
  String get fromFormatted => _fromFormatted ?? '';
  set fromFormatted(String? val) => _fromFormatted = val;

  bool hasFromFormatted() => _fromFormatted != null;

  // "til_formatted" field.
  String? _tilFormatted;
  String get tilFormatted => _tilFormatted ?? '';
  set tilFormatted(String? val) => _tilFormatted = val;

  bool hasTilFormatted() => _tilFormatted != null;

  // "hex" field.
  String? _hex;
  String get hex => _hex ?? '';
  set hex(String? val) => _hex = val;

  bool hasHex() => _hex != null;

  // "diff" field.
  int? _diff;
  int get diff => _diff ?? 0;
  set diff(int? val) => _diff = val;

  void incrementDiff(int amount) => diff = diff + amount;

  bool hasDiff() => _diff != null;

  static ActivityStruct fromMap(Map<String, dynamic> data) => ActivityStruct(
        activity: data['activity'] as String?,
        from: castToType<int>(data['from']),
        til: castToType<int>(data['til']),
        text: data['text'] as String?,
        color: data['color'] as String?,
        name: data['name'] as String?,
        fromNum: data['from_num'] as String?,
        tilNum: data['til_num'] as String?,
        fromFormatted: data['from_formatted'] as String?,
        tilFormatted: data['til_formatted'] as String?,
        hex: data['hex'] as String?,
        diff: castToType<int>(data['diff']),
      );

  static ActivityStruct? maybeFromMap(dynamic data) =>
      data is Map ? ActivityStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'activity': _activity,
        'from': _from,
        'til': _til,
        'text': _text,
        'color': _color,
        'name': _name,
        'from_num': _fromNum,
        'til_num': _tilNum,
        'from_formatted': _fromFormatted,
        'til_formatted': _tilFormatted,
        'hex': _hex,
        'diff': _diff,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'activity': serializeParam(
          _activity,
          ParamType.String,
        ),
        'from': serializeParam(
          _from,
          ParamType.int,
        ),
        'til': serializeParam(
          _til,
          ParamType.int,
        ),
        'text': serializeParam(
          _text,
          ParamType.String,
        ),
        'color': serializeParam(
          _color,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'from_num': serializeParam(
          _fromNum,
          ParamType.String,
        ),
        'til_num': serializeParam(
          _tilNum,
          ParamType.String,
        ),
        'from_formatted': serializeParam(
          _fromFormatted,
          ParamType.String,
        ),
        'til_formatted': serializeParam(
          _tilFormatted,
          ParamType.String,
        ),
        'hex': serializeParam(
          _hex,
          ParamType.String,
        ),
        'diff': serializeParam(
          _diff,
          ParamType.int,
        ),
      }.withoutNulls;

  static ActivityStruct fromSerializableMap(Map<String, dynamic> data) =>
      ActivityStruct(
        activity: deserializeParam(
          data['activity'],
          ParamType.String,
          false,
        ),
        from: deserializeParam(
          data['from'],
          ParamType.int,
          false,
        ),
        til: deserializeParam(
          data['til'],
          ParamType.int,
          false,
        ),
        text: deserializeParam(
          data['text'],
          ParamType.String,
          false,
        ),
        color: deserializeParam(
          data['color'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        fromNum: deserializeParam(
          data['from_num'],
          ParamType.String,
          false,
        ),
        tilNum: deserializeParam(
          data['til_num'],
          ParamType.String,
          false,
        ),
        fromFormatted: deserializeParam(
          data['from_formatted'],
          ParamType.String,
          false,
        ),
        tilFormatted: deserializeParam(
          data['til_formatted'],
          ParamType.String,
          false,
        ),
        hex: deserializeParam(
          data['hex'],
          ParamType.String,
          false,
        ),
        diff: deserializeParam(
          data['diff'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ActivityStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ActivityStruct &&
        activity == other.activity &&
        from == other.from &&
        til == other.til &&
        text == other.text &&
        color == other.color &&
        name == other.name &&
        fromNum == other.fromNum &&
        tilNum == other.tilNum &&
        fromFormatted == other.fromFormatted &&
        tilFormatted == other.tilFormatted &&
        hex == other.hex &&
        diff == other.diff;
  }

  @override
  int get hashCode => const ListEquality().hash([
        activity,
        from,
        til,
        text,
        color,
        name,
        fromNum,
        tilNum,
        fromFormatted,
        tilFormatted,
        hex,
        diff
      ]);
}

ActivityStruct createActivityStruct({
  String? activity,
  int? from,
  int? til,
  String? text,
  String? color,
  String? name,
  String? fromNum,
  String? tilNum,
  String? fromFormatted,
  String? tilFormatted,
  String? hex,
  int? diff,
}) =>
    ActivityStruct(
      activity: activity,
      from: from,
      til: til,
      text: text,
      color: color,
      name: name,
      fromNum: fromNum,
      tilNum: tilNum,
      fromFormatted: fromFormatted,
      tilFormatted: tilFormatted,
      hex: hex,
      diff: diff,
    );

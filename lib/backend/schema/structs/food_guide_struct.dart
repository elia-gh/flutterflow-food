// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodGuideStruct extends BaseStruct {
  FoodGuideStruct({
    String? title,
    String? imageUrl,
  })  : _title = title,
        _imageUrl = imageUrl;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "imageUrl" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  set imageUrl(String? val) => _imageUrl = val;

  bool hasImageUrl() => _imageUrl != null;

  static FoodGuideStruct fromMap(Map<String, dynamic> data) => FoodGuideStruct(
        title: data['title'] as String?,
        imageUrl: data['imageUrl'] as String?,
      );

  static FoodGuideStruct? maybeFromMap(dynamic data) => data is Map
      ? FoodGuideStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'title': _title,
        'imageUrl': _imageUrl,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'imageUrl': serializeParam(
          _imageUrl,
          ParamType.String,
        ),
      }.withoutNulls;

  static FoodGuideStruct fromSerializableMap(Map<String, dynamic> data) =>
      FoodGuideStruct(
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        imageUrl: deserializeParam(
          data['imageUrl'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'FoodGuideStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodGuideStruct &&
        title == other.title &&
        imageUrl == other.imageUrl;
  }

  @override
  int get hashCode => const ListEquality().hash([title, imageUrl]);
}

FoodGuideStruct createFoodGuideStruct({
  String? title,
  String? imageUrl,
}) =>
    FoodGuideStruct(
      title: title,
      imageUrl: imageUrl,
    );

// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FoodDiaryEntryStruct extends BaseStruct {
  FoodDiaryEntryStruct({
    int? id,
    String? name,
    String? image,
    int? rating,
    int? cals,
  })  : _id = id,
        _name = name,
        _image = image,
        _rating = rating,
        _cals = cals;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "rating" field.
  int? _rating;
  int get rating => _rating ?? 0;
  set rating(int? val) => _rating = val;

  void incrementRating(int amount) => rating = rating + amount;

  bool hasRating() => _rating != null;

  // "cals" field.
  int? _cals;
  int get cals => _cals ?? 0;
  set cals(int? val) => _cals = val;

  void incrementCals(int amount) => cals = cals + amount;

  bool hasCals() => _cals != null;

  static FoodDiaryEntryStruct fromMap(Map<String, dynamic> data) =>
      FoodDiaryEntryStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        image: data['image'] as String?,
        rating: castToType<int>(data['rating']),
        cals: castToType<int>(data['cals']),
      );

  static FoodDiaryEntryStruct? maybeFromMap(dynamic data) => data is Map
      ? FoodDiaryEntryStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'image': _image,
        'rating': _rating,
        'cals': _cals,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'rating': serializeParam(
          _rating,
          ParamType.int,
        ),
        'cals': serializeParam(
          _cals,
          ParamType.int,
        ),
      }.withoutNulls;

  static FoodDiaryEntryStruct fromSerializableMap(Map<String, dynamic> data) =>
      FoodDiaryEntryStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        rating: deserializeParam(
          data['rating'],
          ParamType.int,
          false,
        ),
        cals: deserializeParam(
          data['cals'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'FoodDiaryEntryStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FoodDiaryEntryStruct &&
        id == other.id &&
        name == other.name &&
        image == other.image &&
        rating == other.rating &&
        cals == other.cals;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, name, image, rating, cals]);
}

FoodDiaryEntryStruct createFoodDiaryEntryStruct({
  int? id,
  String? name,
  String? image,
  int? rating,
  int? cals,
}) =>
    FoodDiaryEntryStruct(
      id: id,
      name: name,
      image: image,
      rating: rating,
      cals: cals,
    );

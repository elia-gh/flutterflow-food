import 'package:collection/collection.dart';
import 'package:ff_commons/flutter_flow/enums.dart';
export 'package:ff_commons/flutter_flow/enums.dart';

enum CheckboxAlignment {
  top,
  mid,
  bottom,
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (CheckboxAlignment):
      return CheckboxAlignment.values.deserialize(value) as T?;
    default:
      return null;
  }
}

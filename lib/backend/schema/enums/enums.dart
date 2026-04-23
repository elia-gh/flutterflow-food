import "package:whitelableapp_components_library_zjscap/backend/schema/enums/enums.dart"
    as whitelableapp_components_library_zjscap_enums;
import 'package:ff_commons/flutter_flow/enums.dart';
export 'package:ff_commons/flutter_flow/enums.dart';

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (whitelableapp_components_library_zjscap_enums.CheckboxAlignment):
      return whitelableapp_components_library_zjscap_enums
          .CheckboxAlignment.values
          .deserialize(value) as T?;
    default:
      return null;
  }
}

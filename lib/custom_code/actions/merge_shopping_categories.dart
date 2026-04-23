// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import "package:whitelableapp_components_library_zjscap/backend/schema/structs/index.dart"
    as whitelableapp_components_library_zjscap_data_schema;
import "package:whitelableapp_components_library_zjscap/backend/schema/enums/enums.dart"
    as whitelableapp_components_library_zjscap_enums;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

List<dynamic> mergeShoppingCategories(
    List<dynamic> overallList, dynamic inputData, int? quantityOverride) {
  /// MODIFY CODE ONLY BELOW THIS LINE

  if (inputData is! Map ||
      !inputData.containsKey('category') ||
      !inputData.containsKey('ShoppingBasketList')) {
    return overallList;
  }

  final category = inputData['category'];
  final basketItem = inputData['ShoppingBasketList'];

  if (category is! String || basketItem == null || basketItem is! Map) {
    return overallList;
  }

  final newItemId = basketItem['id'];
  final newItemQty = basketItem['quantity'] ?? 1;

  bool categoryFound = false;

  for (var item in overallList) {
    if (item is Map &&
        item['category'] == category &&
        item['ShoppingBasketList'] is List) {
      final basketList = item['ShoppingBasketList'] as List;

      // Check if item with same id already exists
      bool itemMerged = false;
      for (var existing in basketList) {
        if (existing is Map && existing['id'] == newItemId) {
          // Increase quantity if found
          final currentQty = existing['quantity'] ?? 1;
          existing['quantity'] = currentQty + newItemQty;
          itemMerged = true;
          break;
        }
      }

      // If not found, add as new item
      if (!itemMerged) {
        basketList.add(Map<String, dynamic>.from(basketItem));
      }

      categoryFound = true;
      break;
    }
  }

  if (!categoryFound) {
    overallList.add({
      'category': category,
      'ShoppingBasketList': [Map<String, dynamic>.from(basketItem)],
    });
  }

  return overallList;

  /// MODIFY CODE ONLY ABOVE THIS LINE
}

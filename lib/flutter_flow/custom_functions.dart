import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import 'package:ff_commons/flutter_flow/uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import "package:whitelableapp_components_library_zjscap/backend/schema/structs/index.dart"
    as whitelableapp_components_library_zjscap_data_schema;
import "package:whitelableapp_components_library_zjscap/backend/schema/enums/enums.dart"
    as whitelableapp_components_library_zjscap_enums;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/custom_functions.dart'
    as whitelableapp_components_library_zjscap_functions;

double getFoodImportancePercentage(int userImportanceVal) {
  return (userImportanceVal + 5) / 10;
}

List<dynamic> mapToKeyValueList(dynamic map) {
  return map.entries
      .map(
          (entry) => {"key": entry.key, "value": entry.value?.toString() ?? ''})
      .toList();
}

dynamic computeTastePercentage(
  int salty,
  int savoury,
  int bitter,
  int sour,
  int spicy,
  int sweet,
) {
  final keys = ['Salty', 'Savoury', 'Bitter', 'Sour', 'Spicy', 'Sweet'];
  final values = [salty, savoury, bitter, sour, spicy, sweet];
  final total = values.fold<int>(0, (a, b) => a + b);

  if (total == 0) {
    // Return all zeros if sum is zero
    return {for (var k in keys) k: 0};
  }

  // Calculate raw percentages
  final rawPercentages = values.map((v) => (v / total) * 100).toList();

  // Round to nearest integer
  final intPercentages = rawPercentages.map((p) => p.round()).toList();

  // Fix rounding so sum is exactly 100
  int diff = intPercentages.reduce((a, b) => a + b) - 100;
  if (diff != 0) {
    // Find the index with the max percentage
    int idx = intPercentages.indexOf(intPercentages.reduce(math.max));
    intPercentages[idx] -= diff;
  }

  // Build and return the result map
  final result = {
    for (int i = 0; i < keys.length; i++) keys[i]: intPercentages[i]
  };

  return result;
}

bool checkWhyListIfHasData(
  List<dynamic>? whyText,
  String expectedValue,
) {
  if (whyText == null || whyText.isEmpty) return false;

  for (final item in whyText) {
    // Defensive: ensure item is Map with String keys
    if (item is Map && item['ref'] == expectedValue) {
      return true;
    }
  }
  return false;
}

String getCurrentDateYYYYMMDD(String? selectedDateNumber) {
  final now = DateTime.now();
  final year = now.year.toString();
  final month = now.month.toString().padLeft(2, '0');
  final day = (selectedDateNumber ?? now.day.toString()).padLeft(2, '0');
  return '$year-$month-$day';
}

String? formatDateRangeAsLabel(
  String start,
  String end,
) {
  final startDate = DateTime.parse(start);
  final endDate = DateTime.parse(end);

  String _monthAbbr(int month) => [
        'JAN',
        'FEB',
        'MAR',
        'APR',
        'MAY',
        'JUN',
        'JUL',
        'AUG',
        'SEP',
        'OCT',
        'NOV',
        'DEC'
      ][month - 1];

  String format(DateTime date) =>
      date.day.toString().padLeft(2, '0') + ' ' + _monthAbbr(date.month);

  return '${format(startDate)} - ${format(endDate)}';
}

List<dynamic>? mapToTitleValueArray(dynamic input) {
  if (input is Map) {
    final Set<String> units = {'g', 'mg', 'ml'};
    return input.entries.map((entry) {
      List<String> parts = entry.key.toString().split('_');
      String? unit;
      // Check if last part is a unit
      if (parts.isNotEmpty && units.contains(parts.last.toLowerCase())) {
        unit = parts.removeLast().toLowerCase();
      }
      // Format the title-cased label
      String formattedTitle = parts
          .map((word) =>
              word.isNotEmpty ? word[0].toUpperCase() + word.substring(1) : '')
          .join(' ');
      if (unit != null) {
        formattedTitle += ' ($unit)';
      }
      return {
        'title': formattedTitle,
        'value': entry.value,
      };
    }).toList();
  }
  return null;
}

int? convertToInt(String input) {
  return int.parse(input);
}

String? convertToString(String input) {
  return input.toString();
}

String? getDateToday() {
  DateTime now = DateTime.now();
  return now.day.toString();
}

DateTime convertDateStringtoDateTime(String dateStr) {
  return DateTime.parse(dateStr);
}

String convertDateTimeToString(DateTime input) {
  return DateFormat('yyyy-MM-dd').format(input);
}

List<String> convertListDynamicToListString(List<dynamic> dynamicList) {
  return dynamicList.map((item) => item.toString()).toList();
}

String formatDateRange(
  String start,
  String end,
) {
  final months = [
    'JAN',
    'FEB',
    'MAR',
    'APR',
    'MAY',
    'JUN',
    'JUL',
    'AUG',
    'SEP',
    'OCT',
    'NOV',
    'DEC'
  ];
  final startDate = DateTime.parse(start);
  final endDate = DateTime.parse(end);

  final startStr = "${startDate.day} ${months[startDate.month - 1]}";
  final endStr = "${endDate.day} ${months[endDate.month - 1]}";

  return "$startStr - $endStr";
}

String getListSize(List<dynamic> input) {
  return input.length.toString();
}

List<String>? convertStringToArray(String? input) {
  if (input == null || input.trim().isEmpty) {
    return [];
  }

  // Split by comma and trim whitespace around each item
  final parts = input.split(',');

  return parts.map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
}

List<String> extractCategoryNames(dynamic input) {
  if (input == null) return [];

  List<dynamic> jsonList = [];

  // --- CASE 1: input is a JSON string (e.g. raw API response)
  if (input is String) {
    try {
      final decoded = jsonDecode(input);
      if (decoded is List) {
        jsonList = decoded;
      } else if (decoded is Map) {
        jsonList = [decoded];
      } else {
        return [];
      }
    } catch (e) {
      // If not valid JSON, just return empty
      return [];
    }
  }

  // --- CASE 2: input is already a List
  else if (input is List) {
    jsonList = input;
  }

  // --- CASE 3: input is a single Map object
  else if (input is Map) {
    jsonList = [input];
  }

  // --- Extract the "name" field safely ---
  return jsonList
      .where((item) => item is Map && item.containsKey('name'))
      .map((item) {
        final map = item as Map<String, dynamic>;
        final name = map['name'];
        return name != null ? name.toString().trim() : '';
      })
      .where((name) => name.isNotEmpty)
      .toList();
}

int? convertJsonToInt(dynamic input) {
  if (input == null) return 0;

  // If input is already int
  if (input is int) {
    return (input == 1) ? 1 : 0;
  }

  // If input is a string like "1" or "0"
  if (input is String) {
    final trimmed = input.trim().toLowerCase();
    if (trimmed == '1') return 1;
    if (trimmed == '0' || trimmed == 'null' || trimmed.isEmpty) return 0;

    // Try decoding JSON string
    try {
      final decoded = jsonDecode(input);
      return convertJsonToInt(decoded);
    } catch (_) {
      return 0;
    }
  }

  // If input is a map (like {"value": 1})
  if (input is Map && input.containsKey('value')) {
    return convertJsonToInt(input['value']);
  }

  // Fallback
  return 0;
}

List<dynamic> generateSampleFoodBasketData() {
  return [
    {
      "category": "Vegetable",
      "ShoppingBasketList": [
        {
          "name": "Carrot",
          "image":
              "https://www.shutterstock.com/image-photo/fresh-carrot-water-droplets-isolated-600nw-2540189053.jpg",
          "quantity": "2",
        },
        {
          "name": "Broccoli",
          "image":
              "https://upload.wikimedia.org/wikipedia/commons/0/03/Broccoli_and_cross_section_edit.jpg",
          "quantity": "1",
        },
        {
          "name": "Tomato",
          "image":
              "https://upload.wikimedia.org/wikipedia/commons/8/88/Bright_red_tomato_and_cross_section02.jpg",
          "quantity": "1.5",
        },
        {
          "name": "Spinach",
          "image":
              "https://www.shutterstock.com/image-photo/bundle-fresh-spinach-isolated-on-600nw-1375646402.jpg",
          "quantity": "2",
        },
      ],
    },
    {
      "category": "Meat",
      "ShoppingBasketList": [
        {
          "name": "Pork Belly",
          "image":
              "https://media.istockphoto.com/id/1486287990/photo/dry-cured-pork-belly-bacon.jpg?s=612x612&w=0&k=20&c=KOXpCgFbcdXSxEWGZWLRC7DOXt0SK1IyCq7dkm0t3VU=",
          "quantity": "2",
        },
        {
          "name": "Beef Steak",
          "image":
              "https://media.istockphoto.com/id/535786572/photo/grilled-striploin-steak.jpg?s=612x612&w=0&k=20&c=F_vrvwIOWe3vBR2y16Dp4z6d46K1sIY3togU3VYjrpA=",
          "quantity": "4",
        },
        {
          "name": "Ground Pork",
          "image":
              "https://media.istockphoto.com/id/2117289277/photo/raw-fresh-uncooked-minced-pork-beef-lamb-meat.jpg?s=612x612&w=0&k=20&c=KASu9VCEvEulXL9EmVSq9cc9JeVfWAXx6iMj76ftcjo=",
          "quantity": "1",
        },
      ],
    },
  ];
}

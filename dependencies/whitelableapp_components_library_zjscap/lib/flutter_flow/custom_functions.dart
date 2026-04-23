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
import '/backend/schema/enums/enums.dart';

String capitalizeFirstLetter(String input) {
  if (input.isEmpty) {
    return '';
  }

  String cleaned = input.replaceAll('_', ' ');

  List<String> words = cleaned.split(' ');
  List<String> capitalizedWords = words.map((word) {
    if (word.isEmpty) return '';
    return word[0].toUpperCase() + word.substring(1).toLowerCase();
  }).toList();

  return capitalizedWords.join(' ');
}

String? jsonToString(dynamic inputText) {
  return inputText.toString();
}

double calculateProgressWidth(
  double? percentage,
  double screenWidth,
) {
  if (percentage == null) return 0.0;
  return screenWidth * (percentage / 100);
}

String? truncateText(
  String description,
  bool isExpanded,
) {
  if (description.isEmpty) return description;

  int maxLength = 50;

  if (description.length < maxLength) {
    return description;
  } else if (isExpanded) {
    return description;
  } else {
    return description.substring(0, maxLength) + "...";
  }
}

bool isTextOverLimit(String description) {
  int max = 50;
  final length = (description ?? '').runes.length;
  return length > max;
}

String? formatDate(DateTime? date) {
  if (date == null) return null;
  return DateFormat('EEE, MMMM d').format(date);
}

String? returnFileName(FFUploadedFile? file) {
  // return file name
  if (file == null) {
    return '';
  }
  return file?.name;
}

FFUploadedFile base64ToFFUploadFile(
  String base64,
  String fileName,
  String contentType,
) {
  String extension = 'bin';

  // Check if base64 string contains a data URI header
  final headerRegex = RegExp(r'data:(.+?);base64,');
  final headerMatch = headerRegex.firstMatch(base64);

  // Extract MIME type and extension
  if (headerMatch != null) {
    final mimeType = headerMatch.group(1); // e.g. image/png
    if (mimeType != null && mimeType.contains('/')) {
      extension = mimeType.split('/').last; // e.g. png
    }

    // Remove the data URI prefix before decoding
    base64 = base64.split(',').last;
  }

  // Ensure filename has correct extension
  String sanitizedFileName = fileName.trim();
  if (!sanitizedFileName.contains('.')) {
    sanitizedFileName = '$sanitizedFileName.$extension';
  }

  final fileBytes = base64Decode(base64);
  return FFUploadedFile(
    bytes: fileBytes,
    name: sanitizedFileName,
  );
}

String? formatDateString(String dateString) {
  try {
    final parsedDate = DateFormat('M/d/yyyy').parse(dateString);
    return DateFormat('MMM d, y').format(parsedDate);
  } catch (e) {
    return null; // or handle error
  }
}

List<String>? jsonListToStringList(List<dynamic>? jsonList) {
  if (jsonList == null) return null;
  return jsonList.map((item) => item.toString()).toList();
}

String getCurrentDateYYYYMMDD(String? selectedDateNumber) {
  final now = DateTime.now();
  final year = now.year.toString();
  final month = now.month.toString().padLeft(2, '0');
  final day = (selectedDateNumber ?? now.day.toString()).padLeft(2, '0');
  return '$year-$month-$day';
}

DateTime convertDateStringtoDateTime(String dateStr) {
  return DateTime.parse(dateStr);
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

String convertDateTimeToString(DateTime input) {
  return DateFormat('yyyy-MM-dd').format(input);
}

int? stringToInt(String? text) {
  // convert string to int
  if (text == null || text.isEmpty) {
    return null;
  }
  return int.tryParse(text);
}

String? capitalizeText(String text) {
  return text.toUpperCase();
}

String formatDateWithDash(String dateString) {
  try {
    final date = DateFormat('dd/MM/yyyy').parse(dateString);
    return DateFormat('yyyy-MM-dd').format(date);
  } catch (e) {
    return dateString; // fallback if parsing fails
  }
}

int? getDayFromDate(String dateString) {
  if (dateString == null || dateString.isEmpty) {
    return null;
  }
  try {
    // Define the format of the input string. 'd/M/y' handles single digits.
    final format = DateFormat('d/M/y');
    // Parse the string into a DateTime object.
    final dateTime = format.parse(dateString);
    // Return the day from the parsed date.
    return dateTime.day;
  } catch (e) {
    // If the string format is wrong, return null.
    print('Error parsing date string: $e');
    return null;
  }
}

String maskEmail(String email) {
  if (email.length <= 5) {
    return email; // Nothing to mask
  }
  return email.substring(0, 2) +
      '*' * (email.length - 5) +
      email.substring(email.length - 3);
}

String? newCustomFunction() {
  // Use today's date. If you add a DateTime parameter in FlutterFlow,
  // replace this with that parameter (e.g., `final date = yourParam;`).
  final date = DateTime.now();

  // Abbreviated month, e.g., "Aug"
  final month = DateFormat('MMM').format(date);

  // Day number
  final d = date.day;

  // Ordinal suffix
  String suffix;
  if (d >= 11 && d <= 13) {
    suffix = 'th';
  } else {
    switch (d % 10) {
      case 1:
        suffix = 'st';
        break;
      case 2:
        suffix = 'nd';
        break;
      case 3:
        suffix = 'rd';
        break;
      default:
        suffix = 'th';
    }
  }

  // Final string: "Aug, 1st"
  return '$month, $d$suffix';
}

String? formatMonthDayOrdinal(DateTime date) {
  final month = DateFormat('MMM').format(date);
  final d = date.day;

  String suffix;
  if (d >= 11 && d <= 13) {
    suffix = 'th';
  } else {
    switch (d % 10) {
      case 1:
        suffix = 'st';
        break;
      case 2:
        suffix = 'nd';
        break;
      case 3:
        suffix = 'rd';
        break;
      default:
        suffix = 'th';
    }
  }

  return '$month, $d$suffix';
}

String? formatDateddMMyy(String date) {
  try {
    return DateFormat('dd/MM/yy').format(DateTime.parse(date));
  } catch (e) {
    return null; // return null if parsing fails
  }
}

bool stringContains(
  String? sourceText,
  String? substring,
) {
// Returns True if 'substring' is found within 'sourcetext', otherwise False.     Case-sensitive by default.
  if (sourceText == null || substring == null) {
    return false;
  }
  return sourceText.contains(substring);
}

String? formatNumberWithCommas(int? value) {
  if (value == null) {
    return null;
  }

  final formatter = NumberFormat('#,###');
  return formatter.format(value);
}

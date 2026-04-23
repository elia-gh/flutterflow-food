// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

//WORK IN PROGRESS
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:device_info_plus/device_info_plus.dart';

Future<DeviceInfoStruct> getUserDeviceInfo() async {
  final deviceInfoPlugin = DeviceInfoPlugin();
  String? deviceId;
  String deviceType = '';

  try {
    if (kIsWeb) {
      // Web does not provide a unique device ID, so you can return a placeholder or generate a UUID
      deviceType = 'web';
      deviceId = 'WebDeviceID'; // Or use a generated UUID for web if needed
    } else if (Platform.isAndroid) {
      final androidInfo = await deviceInfoPlugin.androidInfo;
      deviceId = androidInfo.id;
      deviceType = 'android';
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfoPlugin.iosInfo;
      deviceId = iosInfo.identifierForVendor;
      deviceType = 'ios';
    } else {
      deviceType = 'unknown';
      deviceId = 'unsupported_platform';
    }
  } catch (e, st) {
    debugPrint('getDeviceInfo error: $e\n$st');
    deviceId = 'error';
    deviceType = 'error';
  }

  return DeviceInfoStruct(
    deviceId: deviceId,
    deviceType: deviceType,
  );
}

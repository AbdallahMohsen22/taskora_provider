import 'dart:async';
import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:taskora_provider/core/config/app_config.dart';
import 'package:taskora_provider/core/config/app_initializer.dart';
import 'package:taskora_provider/core/exceptions/exception_observer.dart';
import 'package:taskora_provider/core/utils/device_utils.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/material_app.dart';

void main() => runZonedGuarded(_runMyApp, _reportError);

Future<void> _runMyApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInitializer(AppConfig.getInstance()).init();
  final deviceId = await DeviceUtils.getDeviceId();
  logI("📱 Device ID: $deviceId");
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    _reportError(details.exception, details.stack ?? StackTrace.current);
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    _reportError(error, stack);
    return true;
  };

  runApp(const MyApp());
}

void _reportError(Object error, StackTrace stackTrace) {
  logDartError(error, stackTrace);
  try {
    if (Firebase.apps.isNotEmpty) {
      FirebaseCrashlytics.instance.recordError(
        error,
        stackTrace,
        fatal: true,
        information: ["diagnostics", "version 1.0.0"],
      );
    }
  } catch (_) {
    // Fallback to console if Crashlytics fails
    debugPrint("Failed to report error to Crashlytics: $error");
  }
}

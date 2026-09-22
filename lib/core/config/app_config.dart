import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:taskora_provider/core/config/app_initializer.dart';
import 'package:taskora_provider/core/database/hive_service.dart';
import 'package:taskora_provider/core/dependency_injection/injector.dart';
import 'package:taskora_provider/core/exceptions/exception_observer.dart';
import 'package:taskora_provider/core/resources/firebase/firebase_resources.dart';
import 'package:taskora_provider/core/service/fcm_service.dart';
import 'package:taskora_provider/core/theme/app_text_styles.dart';
import 'package:taskora_provider/core/utils/cubit_observer.dart';
import 'package:taskora_provider/core/utils/logger.dart';
import 'package:taskora_provider/firebase_options.dart';
import 'package:universal_platform/universal_platform.dart';

import '../../generated/l10n.dart';

class AppConfig extends ApplicationConfig {
  factory AppConfig.getInstance() {
    return _instance;
  }

  AppConfig._();

  static final AppConfig _instance = AppConfig._();

  @override
  Future<void> config() async {
    Bloc.observer = appCubitObserver;

    // Critical initialization: Firebase
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }
    } catch (e) {
      logE("🔴 Critical: Firebase initialization failed: $e. The app may be unstable.");
    }

    // Pre-resolve dependencies (SharedPreferences, Dio)
    try {
      configureDependencies();
    } catch (e) {
      logE("🔴 Critical: Dependency injection failed: $e. This WILL break the app.");
      // If DI fails, we probably can't even show an error screen properly, but we'll try to continue.
    }

    // Non-critical: FCM (should not block app launch)
    try {
      await FcmService.fcmInit();
    } catch (e) {
      logW("⚠️ Optional: FCM initialization failed: $e");
    }

    // Non-critical: HydratedStorage
    try {
      HydratedBloc.storage = await HydratedStorage.build(
        storageDirectory: UniversalPlatform.isWeb
            ? HydratedStorageDirectory.web
            : HydratedStorageDirectory((await getTemporaryDirectory()).path),
      );
    } catch (e) {
      logE("⚠️ Optional: HydratedStorage initialization failed: $e");
    }

    // Non-critical: Hive
    try {
      await HiveFactory.create();
    } catch (e) {
      logE("⚠️ Optional: Hive initialization failed: $e");
    }

    // Non-critical: ScreenUtil
    try {
      await ScreenUtil.ensureScreenSize();
    } catch (e) {
      logE("⚠️ Optional: ScreenUtil initialization failed: $e");
    }

    // Error Builder and Listeners Setup
    _setupErrorHandling();

    // Firebase Messaging handlers
    try {
      if (UniversalPlatform.isAndroid || UniversalPlatform.isIOS) {
        await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
        if (UniversalPlatform.isAndroid) {
          await FirebaseResources().android();
        } else {
          await FirebaseResources().ios();
        }
      }
    } catch (e) {
      logW("⚠️ Platform specific Firebase setup failed: $e");
    }
  }

  void _setupErrorHandling() {
    ErrorWidget.builder = (FlutterErrorDetails errorDetails) {
      // Also print to the console so the real build error is visible during
      // development, not just whatever gets reported to Crashlytics.
      logFlutterError(errorDetails);
      try {
        FirebaseCrashlytics.instance.recordError(
          errorDetails.exception,
          errorDetails.stack,
          reason: 'UI build error',
        );
      } catch (_) {}

      // ErrorWidget.builder replaces just the ONE widget that crashed,
      // wherever it sits in the tree - it is not necessarily the app root.
      // Returning a full MaterialApp here (as this previously did) nests a
      // second MaterialApp inside the real one; that nested MaterialApp's
      // own Scaffold/ScaffoldMessenger then fails with "No MediaQuery
      // widget ancestor found" because it isn't wrapped by the engine's
      // View the way the real root MaterialApp is - masking the original
      // error behind a second, unrelated crash. A bare Material avoids
      // that: it needs no Navigator/MediaQuery of its own and renders
      // correctly no matter where in the tree it's inserted.
      return Material(
        color: Colors.white,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              S.current.common_somethingWentWrong,
              textAlign: TextAlign.center,
              style: CustomTextStyle.kTextStyleF18,
            ),
          ),
        ),
      );
    };

    FlutterError.onError = (FlutterErrorDetails details) {
      logFlutterError(details);
      try {
        FirebaseCrashlytics.instance.recordError(
          details.exception,
          details.stack,
          fatal: true,
          reason: details.summary,
          information: ["Flutter Error"],
        );
      } catch (_) {}
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      try {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      } catch (_) {}
      return true;
    };
  }
}

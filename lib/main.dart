
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'services/ad_mob_service.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp();

  // Pass all uncaught errors from the framework to Crashlytics.
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

  if (kDebugMode) {
     // Force crashlytics to enabled in debug for testing, or keep disabled.
     // await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
  }

  // Initialize AdMob
  final adMobService = AdMobService();
  await adMobService.initialize();

  runApp(const MyApp());
}
